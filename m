From: "D3vil0p3r" <D3vil0p3r@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] htb-toolkit: init at 1.0.0
Date: Wed, 21 Oct 2026 10:43:57 +0000
Message-ID: <571504.rc4335845206@nixpkgs.nixlore.dev>
In-Reply-To: <571504.rc4335116749@nixpkgs.nixlore.dev>
References: <571504@nixpkgs.nixlore.dev> <571504.rc4335116749@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571504#discussion_r4335845206
X-GitHub-Login: D3vil0p3r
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

If you mean something like:
```nix
  wrapProgram $out/bin/htb-toolkit \
    --prefix PATH : ${lib.makeBinPath [ coreutils gzip libsecret openvpn killall ]}
```
it is not suitable because a PATH wrapper wouldn’t work for these two: both killall and openvpn are invoked via sudo (in src/vpn.rs), and sudo resets PATH to secure_path, so the wrapped PATH wouldn’t be visible. This is the reason why I used `substituteInPlace`.
