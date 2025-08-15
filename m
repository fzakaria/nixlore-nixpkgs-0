From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gophertube: init at 2.8.0
Date: Fri, 15 Aug 2025 07:35:54 +0000
Message-ID: <433755.rc2278462654@nixpkgs.nixlore.dev>
In-Reply-To: <433755.patch.d80652857e53@nixpkgs.nixlore.dev>
References: <433755@nixpkgs.nixlore.dev> <433755.patch.d80652857e53@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/433755#discussion_r2278462654
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/go/gophertube/package.nix b/pkgs/by-name/go/gophertube/package.nix
> @@ -0,0 +1,36 @@
> [...]
> +
> +  vendorHash = "sha256-WfVoCxzMk+h4AP1zgTNRXTpj8Ltu71YrsQ7OoU3Y4tg=";
> +
> +  buildInputs = [
> +    mpv
> +    fzf
> +    chafa
> +  ];

```suggestion
  nativeBuildInputs = [ makeBinaryWrapper ];

  propagatedUserEnvPkgs = [
    yt-dlp
    mpv
    fzf
    chafa
  ];

  postInstall = ''
    wrapProgram $out/bin/gophertube \
      --suffix PATH : ${lib.makeBinPath finalAttrs.propagatedUserEnvPkgs}
  '';
```

After some grepping of the source code, based on my limited knowledge in Go, I think the program expects the deps to be in the system `PATH` at runtime.

```
internal/app/modes.go:155:                    actionDl := exec.Command("yt-dlp", ytDlpArgs...)
```

```
internal/app/modes.go:23:    if path, err := exec.LookPath("mpv"); err == nil {
```

```
internal/app/modes.go:110:            action := exec.Command("fzf", "--prompt=Action: ")
```
