From: "AndrewBastin" <AndrewBastin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cursor-cli: init at 0-unstable-2025-08-22
Date: Sat, 09 Aug 2025 02:13:07 +0000
Message-ID: <432035.rc2264200022@nixpkgs.nixlore.dev>
In-Reply-To: <432035.rc2263851452@nixpkgs.nixlore.dev>
References: <432035@nixpkgs.nixlore.dev> <432035.rc2263851452@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/432035#discussion_r2264200022
X-GitHub-Login: AndrewBastin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/cu/cursor-agent/package.nix b/pkgs/by-name/cu/cursor-agent/package.nix
> @@ -0,0 +1,60 @@
> [...]
> +  sources = {
> +    x86_64-linux = fetchurl {
> +      url = "https://downloads.cursor.com/lab/${version}/linux/x64/agent-cli-package.tar.gz";
> +      hash = "sha256-AwwfNJU4+ndvO5DAY7cfpKBVqQz7QiCB4IPY57Ri2iQ=";
> +    };
> +    aarch64-linux = fetchurl {
> +      url = "https://downloads.cursor.com/lab/${version}/linux/arm64/agent-cli-package.tar.gz";
> +      hash = "sha256-ikoxUvpLMngDOlHawq7i69mOcPGkV8q1capDU83QMWs=";

The hash actually did change. The derivation went through on `aarch64-linux` the first time I ran, but the executables inside it were `x86_64-linux`. So probably an oopsie on the Cursor end that they patched later.
