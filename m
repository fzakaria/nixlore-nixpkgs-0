From: "iamanaws" <iamanaws@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fasmarm: init at 1.44
Date: Fri, 21 Aug 2026 04:51:30 +0000
Message-ID: <553383.rc3827348162@nixpkgs.nixlore.dev>
In-Reply-To: <553383.patch.50eba766e6e4@nixpkgs.nixlore.dev>
References: <553383@nixpkgs.nixlore.dev> <553383.patch.50eba766e6e4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/553383#discussion_r3827348162
X-GitHub-Login: iamanaws
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fa/fasmarm/package.nix b/pkgs/by-name/fa/fasmarm/package.nix
> @@ -0,0 +1,80 @@
> [...]
> +    fi
> +
> +    wrapProgram $out/bin/fasmarm \
> +      --set-default INCLUDE "$out/share/fasmarm/include"
> +
> +    runHook postInstall
> +  '';
> +

let's add a install check / test to validate
```suggestion

  doInstallCheck = true;
  installCheckPhase = ''
    runHook preInstallCheck

    cat > test.asm <<'EOF'
    include 'macro/armstruc.inc'
    processor cpu64_v8
    code64
    mov x0,42
    EOF
    printf '\x40\x05\x80\xd2' > expected.bin

    $out/bin/fasmarm test.asm test.bin
    cmp expected.bin test.bin

    runHook postInstallCheck
  '';
```
