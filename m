From: "nicolas-goudry" <nicolas-goudry@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kdrive: init at 4.0.4
Date: Mon, 29 Jun 2026 13:01:03 +0000
Message-ID: <536261.c4832881876@nixpkgs.nixlore.dev>
In-Reply-To: <536261@nixpkgs.nixlore.dev>
References: <536261@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/536261#issuecomment-4832881876
X-GitHub-Login: nicolas-goudry
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> It's merged.

Saw that, thanks!

nixpkgs-vet is failing, you have to add:

```
strictDeps = true;
__structuredAttrs = true;
```

in the derivation.

> What is doing the option 3 exactly ?

This is adding the `desktop-file-utils` and `xdg-utils` packages, which respectively provide `update-desktop-database` and `xdg-mime` commands used here:

- https://github.com/Infomaniak/desktop-kDrive/blob/3.8.5/src/libcommonserver/utility/utility_linux.cpp#L312
- https://github.com/Infomaniak/desktop-kDrive/blob/3.8.5/src/libcommonserver/utility/utility_linux.cpp#L320

This is the process which registers the dynamic desktop file system-wide after its creation, effectively allowing apps (browsers in this case) to know which app to use to open `kdrive://` URL schemes triggered by the browser login flow.
