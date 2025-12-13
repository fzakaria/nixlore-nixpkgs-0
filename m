From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] renode: dotnet sdk 6 -> 9
Date: Sat, 13 Dec 2025 23:10:23 +0000
Message-ID: <470522.rc2616585239@nixpkgs.nixlore.dev>
In-Reply-To: <470522.patch.8e7fcdaa47cc@nixpkgs.nixlore.dev>
References: <470522@nixpkgs.nixlore.dev> <470522.patch.8e7fcdaa47cc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/470522#discussion_r2616585239
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/re/renode/package.nix b/pkgs/by-name/re/renode/package.nix
> @@ -79,18 +72,52 @@ buildDotnetModule rec {
> [...]
> +      index 73a01e5b..b8953bf6 100644
> +      --- a/src/Renode/Properties/AssemblyInfo.template
> +      +++ b/src/Renode/Properties/AssemblyInfo.template
> +      @@ -6,28 +6,19 @@ using System.Runtime.Versioning;
> +       // Change them to the values specific to your project.
> +
> +       [assembly: AssemblyTitle("Renode")]
> +      -#if (DEBUG)

Deleting this doesn't have any effect, as we always build in release, right?
I think it's better keep the patch smaller than eliminate "unreachable" code.
