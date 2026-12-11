From: "tfc" <tfc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sis: init at 1.0.1
Date: Fri, 11 Dec 2026 08:38:54 +0000
Message-ID: <600240.rc4885251259@nixpkgs.nixlore.dev>
In-Reply-To: <600240.rc4878121126@nixpkgs.nixlore.dev>
References: <600240@nixpkgs.nixlore.dev> <600240.rc4878121126@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600240#discussion_r4885251259
X-GitHub-Login: tfc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/si/sis/package.nix b/pkgs/by-name/si/sis/package.nix
> @@ -0,0 +1,36 @@
> +{

sorry @Guelakais it seems you are mixing things here, please correct me if i got your reply wrong.

For *building* this app, we have no systemd deps. It builds perfectly fine without systemd. so all your build phase, check phase, test phase comments don't really apply here.

At runtime, `sis` calls systemd tools to gather the information that the user wants to see. This will work out of the box on all systems that have systemd (leftover risk for interface version mismatches, mostly negligible).

If you run the app on one of the distros that don't have systemd, it will crash out with an error that is specific enough so that the user sees that there is no systemd to work on.
