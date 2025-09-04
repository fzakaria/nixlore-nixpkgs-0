From: "copilot-pull-request-reviewer" <copilot-pull-request-reviewer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ceph: patch getopt path at build time
Date: Thu, 04 Sep 2025 18:42:29 +0000
Message-ID: <440224.rc2323138541@nixpkgs.nixlore.dev>
In-Reply-To: <440224.r3186678216@nixpkgs.nixlore.dev>
References: <440224@nixpkgs.nixlore.dev> <440224.r3186678216@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/440224#discussion_r2323138541
X-GitHub-Login: copilot-pull-request-reviewer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/filesystems/ceph/default.nix b/pkgs/tools/filesystems/ceph/default.nix
> @@ -498,6 +499,13 @@ rec {
> [...]
>  
> +      substituteInPlace \
> +        src/ceph-osd-prestart.sh \
> +        src/ceph-post-file.in \
> +        src/init-ceph.in \
> +        --replace-fail "GETOPT=/usr/local/bin/getopt" "GETOPT=${getopt}/bin/getopt" \
> +        --replace-fail "GETOPT=getopt" "GETOPT=${getopt}/bin/getopt"
> +

[nitpick] The `substituteInPlace` command spans multiple files and replacements. Consider splitting this into separate commands for each file or group of related files to improve readability and make it easier to debug if one of the files doesn't exist.
```suggestion
      substituteInPlace src/ceph-osd-prestart.sh \
        --replace-fail "GETOPT=/usr/local/bin/getopt" "GETOPT=${getopt}/bin/getopt" \
        --replace-fail "GETOPT=getopt" "GETOPT=${getopt}/bin/getopt"

      substituteInPlace src/ceph-post-file.in \
        --replace-fail "GETOPT=/usr/local/bin/getopt" "GETOPT=${getopt}/bin/getopt" \
        --replace-fail "GETOPT=getopt" "GETOPT=${getopt}/bin/getopt"

      substituteInPlace src/init-ceph.in \
        --replace-fail "GETOPT=/usr/local/bin/getopt" "GETOPT=${getopt}/bin/getopt" \
        --replace-fail "GETOPT=getopt" "GETOPT=${getopt}/bin/getopt"
```
