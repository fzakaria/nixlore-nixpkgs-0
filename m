From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/homebox: set TMPDIR to fix uploading attachments/images
Date: Wed, 14 Jan 2026 18:03:32 +0000
Message-ID: <479022.rc2691496743@nixpkgs.nixlore.dev>
In-Reply-To: <479022.rc2691171637@nixpkgs.nixlore.dev>
References: <479022@nixpkgs.nixlore.dev> <479022.rc2691171637@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/479022#discussion_r2691496743
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/homebox.nix b/nixos/modules/services/web-apps/homebox.nix
> @@ -92,6 +94,12 @@ in
> [...]
>          HBOX_OPTIONS_CHECK_GITHUB_RELEASE = "false";
>          HBOX_MODE = "production";
> +        # Fix this startup issue:
> +        #   failed to create modcache index dir: mkdir /var/empty/.cache: read-only file system
> +        HOME = "/var/lib/homebox";
> +        # Fix uploading/saving attachments/images:
> +        # [...] rename /tmp/ced4804c80b1ed1f6e88060f6d829db421e6dbf3a189715265900b5d6b0243ed.1889b3d16ab36e22.tmp /var/lib/homebox/data/5f42f81b-e9ad-4495-b6a6-9e9f704db30e/documents/ced4804c80b1ed1f6e88060f6d829db421e6dbf3a189715265900b5d6b0243ed: invalid cross-device link" [...]
> +        TMPDIR = "/var/lib/homebox/tmp";

@PatrickDaG: I'm sorry, but I'm not motivated to try that. The `no_tmp_dir` isn't documented (but I did see it in the source code). What does it do? Will dependencies of homebox adhere to that setting? Our systemd service hardening prevents certain filesystem operations from working in /tmp, and setting $TMPDIR fixes all of it.

I think at this point this PR is more or less "take it or leave it". Reviews already pushed the HOME/TMPDIR implementation detail into being exposed publicly next to the HBOX_* settings, in order to support a use case I'm not a fan of; putting state outside of StateDirectory instead of using bind mounts. I don't want to go further away from the "hotfix" this set out to be. You're also free to make a follow up PR that changes/reverts the code in this PR, or close this and make your own PR. But please ensure that using attachment in homebox work. Since we don't have that feature covered in `nixosTests.homebox`, verifying that feature is currently manual work.
