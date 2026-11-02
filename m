From: "marie-bnl" <marie-bnl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pomme-client, pomme-launcher: init
Date: Mon, 02 Nov 2026 03:08:28 +0000
Message-ID: <554124.c6568086548@nixpkgs.nixlore.dev>
In-Reply-To: <554124@nixpkgs.nixlore.dev>
References: <554124@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/554124#issuecomment-6568086548
X-GitHub-Login: marie-bnl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Some remarks on `pomme-client`:

- Why not use the fetched source's `Cargo.lock` instead of bundling it in nixpkgs?
  (Note I'm not a nixpkgs contributor, I don't know how it's traditionally done here)

- Some libraries (`libx*`, `wayland`, `libGL`) seem to only be runtime dependencies and not need to figure in `buildInputs`. I've been successfully building the package after boiling it down to:

```
  buildInputs = [
    vulkan-loader
    alsa-lib
    udev
  ];
```
