From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] htb-toolkit: init at 1.0.0
Date: Wed, 21 Oct 2026 09:22:43 +0000
Message-ID: <571504.rc4335116749@nixpkgs.nixlore.dev>
In-Reply-To: <571504.patch.a9ab6ed67204@nixpkgs.nixlore.dev>
References: <571504@nixpkgs.nixlore.dev> <571504.patch.a9ab6ed67204@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571504#discussion_r4335116749
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ht/htb-toolkit/package.nix b/pkgs/by-name/ht/htb-toolkit/package.nix
> @@ -0,0 +1,68 @@
> [...]
> +      --replace-fail "\"base64\"" "\"${coreutils}/bin/base64\"" \
> +      --replace-fail "\"gunzip\"" "\"${gzip}/bin/gunzip\""
> +    substituteInPlace src/appkey.rs \
> +      --replace-fail secret-tool ${lib.getExe libsecret}
> +    substituteInPlace src/vpn.rs \
> +      --replace-fail "arg(\"openvpn\")" "arg(\"${openvpn}/bin/openvpn\")" \
> +      --replace-fail "arg(\"killall\")" "arg(\"${killall}/bin/killall\")"
> +  '';

At first glance it looks like that we need a wrapper because of the requirements.
