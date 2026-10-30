From: "JohnRTitor" <JohnRTitor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-26.05] vscode: 1.142.0 -> 1.144.0
Date: Fri, 30 Oct 2026 09:51:39 +0000
Message-ID: <580502.rc4422386406@nixpkgs.nixlore.dev>
In-Reply-To: <580502.patch.ed7283ff6395@nixpkgs.nixlore.dev>
References: <580502@nixpkgs.nixlore.dev> <580502.patch.ed7283ff6395@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/580502#discussion_r4422386406
X-GitHub-Login: JohnRTitor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/vscode/vscode.nix b/pkgs/applications/editors/vscode/vscode.nix
> @@ -24,7 +24,6 @@ let
>    plat =
>      {
>        x86_64-linux = "linux-x64";
> -      x86_64-darwin = "darwin";

Current state of the PR drops x86 darwin support, which is breaking on a stable release.

You don't need to cherry-pick the commits directly. Just bump to the latest release (as in master branch), and recompute the hash for x86-darwin.

Add a not cherry picked line in the commit message.
