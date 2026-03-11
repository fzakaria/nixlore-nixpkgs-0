From: "Allsimon" <Allsimon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kube-diagrams: init at 0.9.0
Date: Wed, 11 Mar 2026 08:36:11 +0000
Message-ID: <495231.rc2916749539@nixpkgs.nixlore.dev>
In-Reply-To: <495231.rc2908212083@nixpkgs.nixlore.dev>
References: <495231@nixpkgs.nixlore.dev> <495231.rc2908212083@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/495231#discussion_r2916749539
X-GitHub-Login: Allsimon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ku/kube-diagrams/package.nix b/pkgs/by-name/ku/kube-diagrams/package.nix
> @@ -0,0 +1,48 @@
> [...]
> +  '';
> +
> +  installPhase = ''
> +    runHook preInstall
> +
> +    mkdir -p $out/bin
> +    cp -r bin/* $out/bin/
> +    chmod +x $out/bin/*-diagrams

I tried it but the bin kube-diagrams expect to find the YAML where the script is: https://github.com/philippemerle/KubeDiagrams/blob/main/bin/kube-diagrams#L96
```
❯ result/bin/kube-diagrams
Traceback (most recent call last):
  File "/home/foo/dev/nixpkgs/result/bin/kube-diagrams", line 95, in <module>
    with open(DIRNAME + "/kube-diagrams.yaml", encoding="utf-8") as f:
         ~~~~^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
FileNotFoundError: [Errno 2] No such file or directory: '/home/foo/dev/nixpkgs/result/bin/kube-diagrams.yaml'
```
