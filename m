From: "GetPsyched" <GetPsyched@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] atlauncher: fix aarch64-linux build
Date: Sat, 23 May 2026 05:29:06 +0000
Message-ID: <523233.rc3292147479@nixpkgs.nixlore.dev>
In-Reply-To: <523233.rc3292100399@nixpkgs.nixlore.dev>
References: <523233@nixpkgs.nixlore.dev> <523233.rc3292100399@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/523233#discussion_r3292147479
X-GitHub-Login: GetPsyched
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/at/atlauncher/package.nix b/pkgs/by-name/at/atlauncher/package.nix
> @@ -52,8 +58,6 @@ stdenvNoCC.mkDerivation (finalAttrs: {
>  
>    gradleFlags = [
>      "-Dorg.gradle.java.home=${jdk17_headless.home}"
> -    "--exclude-task"
> -    "createExe"

Ah the `createExe` task was removed upstream anyway (replaced by `createApp`).

I'll take that up as an enhancement in a later PR.
