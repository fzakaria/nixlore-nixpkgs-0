From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nmh: adopt package
Date: Fri, 25 Jul 2025 16:57:03 +0000
Message-ID: <427926.rc2231610861@nixpkgs.nixlore.dev>
In-Reply-To: <427926.rc2231118573@nixpkgs.nixlore.dev>
References: <427926@nixpkgs.nixlore.dev> <427926.rc2231118573@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/427926#discussion_r2231610861
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/nm/nmh/package.nix b/pkgs/by-name/nm/nmh/package.nix
> @@ -20,24 +19,28 @@
> [...]
>    version = "1.8";
> -  src = fetchFromSavannah {
> -    repo = "nmh";
> -    rev = finalAttrs.version;
> -    hash = "sha256-ShAdinvBA7guVBhjqTelBRiUzyo5KqHcawlQS9kXtqs=";
> +
> +  src = fetchurl {
> +    url = "mirror://savannah/${finalAttrs.pname}/${finalAttrs.pname}-${finalAttrs.version}.tar.gz";

`fetchFromSavannah` also grabs a CGit snapshot tarball, so git history isn't preserved there either and could be tampered with like XZ.

It is possible to use `fetchgit` in this scenario but it seems like the better way is to use mirrors. Other package distributions such as Fedora also use GNU Savannah mirrors[1]. 

1: https://koji.fedoraproject.org/koji/buildinfo?buildID=2626688

```spec
Name:          nmh
Version:       1.8
Release:       8%{?dist}
Summary:       A capable MIME-email-handling system with a command-line interface
# Automatically converted from old format: BSD - review is highly recommended.
License:       LicenseRef-Callaway-BSD
URL:           https://savannah.nongnu.org/projects/nmh
Source0:       https://download-mirror.savannah.gnu.org/releases/%{name}/%{name}-1.8.tar.gz
```
