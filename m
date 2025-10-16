From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] autograder: init at 0-unstable-2026-10-27
Date: Thu, 16 Oct 2025 08:21:57 +0000
Message-ID: <429520.rc2435017829@nixpkgs.nixlore.dev>
In-Reply-To: <429520.patch.cfe7416206ab@nixpkgs.nixlore.dev>
References: <429520@nixpkgs.nixlore.dev> <429520.patch.cfe7416206ab@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/429520#discussion_r2435017829
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/au/autograder/package.nix b/pkgs/by-name/au/autograder/package.nix
> @@ -0,0 +1,58 @@
> +{
> +  lib,
> +  python3,
> +  fetchFromGitHub,
> +  digital,
> +}:
> +
> +python3.pkgs.buildPythonApplication {

- `python3.pkgs` has some issues, so it is recommanded to use `python3Packages` (I wont go into details, since they are quite complex, but you may read more here: #211340)

```suggestion
python3Packages.buildPythonApplication {
```

Applies also on other `python3.pkgs`!
