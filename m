From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] udp514-journal: new package and module - forwarding remote logs to journal.
Date: Tue, 11 Aug 2026 22:19:10 +0000
Message-ID: <461073.rc3762128652@nixpkgs.nixlore.dev>
In-Reply-To: <461073.patch.f1935fe4c975@nixpkgs.nixlore.dev>
References: <461073@nixpkgs.nixlore.dev> <461073.patch.f1935fe4c975@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/461073#discussion_r3762128652
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ud/udp514-journal/package.nix b/pkgs/by-name/ud/udp514-journal/package.nix
> @@ -0,0 +1,46 @@
> [...]
> +  ];
> +
> +  # brute-force patching - remove /usr/ from install paths
> +  patchPhase = ''
> +    substituteInPlace Makefile --replace-fail "/usr/" "/"
> +
> +    runHook postPatch
> +  '';

Overriding `patchPhase` disables downstream users from applying their own patches via `.overrideAttrs { patches = [ ... ]; }`

I'd also suggest explicitly adding `$(DESTDIR)` to the replacement search, so we don't suddenly start replacing unintended paths during a package bump. It also acts as documentation for the original intention.

```suggestion
  # brute-force patching - remove /usr/ from install paths
  postPatch = ''
    substituteInPlace Makefile \
      --replace-fail '$(DESTDIR)/usr/' '$(DESTDIR)/'
  '';
```
