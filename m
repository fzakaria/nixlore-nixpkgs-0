From: "neobrain" <neobrain@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] processing: 4.4.10 -> 4.5.6
Date: Sun, 27 Sep 2026 21:39:23 +0000
Message-ID: <554159.rc4117044448@nixpkgs.nixlore.dev>
In-Reply-To: <554159.patch.3294da3b9719@nixpkgs.nixlore.dev>
References: <554159@nixpkgs.nixlore.dev> <554159.patch.3294da3b9719@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/554159#discussion_r4117044448
X-GitHub-Login: neobrain
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pr/processing/deps.json b/pkgs/by-name/pr/processing/deps.json
> @@ -708,306 +1031,447 @@
> [...]
> -  "org/jetbrains/compose/components#components-ui-tooling-preview/1.7.1": {
> -   "module": "sha256-Sg+r3l9nuNBt2ROhFO5dTIPwMiGo/rqDdmK0AmhoLKM=",
> -   "pom": "sha256-OGru3f/uG6BKQFFYry7IzU37j6tjnTZ2/387e+jv5ds="
> -  },
> -  "org/jetbrains/compose/desktop#desktop-jvm-linux-x64/1.7.1": {
> -   "pom": "sha256-j3b7Tvcsgj83U5A82QyLVRkeYtZJOddu9VFLtbIzz5U="
> -  },
> -  "org/jetbrains/compose/desktop#desktop-jvm-linux-arm64/1.7.1": {

Careful with the arm64 dependencies in this file -- running `mitmCache.update` on an x86 system will silently drop these, but they are required for the aarch64-linux build to work.
