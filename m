From: "booxter" <booxter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] openssl: fall back to the default profile CA bundle on Linux; prefer /etc bundle on Darwin
Date: Tue, 06 Oct 2026 02:27:55 +0000
Message-ID: <570263.c6008088203@nixpkgs.nixlore.dev>
In-Reply-To: <570263@nixpkgs.nixlore.dev>
References: <570263@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/570263#issuecomment-6008088203
X-GitHub-Login: booxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I like to be able to point to different CA bundles in the nix store and not a global one in /etc.

I don't think your ability to do it with a wrapper that would set `NIX_SSL_CERT_FILE` or `SSL_CERT_FILE` is impeded here?

---

This PR is doing two behavioral changes:

1. for linux, if `/etc/ssl/certs/ca-certificates.crt` doesn't exist, then **fall back to nix profile bundle**.
2. for darwin, if `/etc/ssl/certs/ca-certificates.crt` exists, **prefer it**, before falling back to nix profile bundle.

(1) and (2) combined make for _unified experience_ on both platforms:

1. if /etc bundle exists, prefer it (deployed either by NixOS modules or nix-darwin modules, or another distro specific means).
2. if it doesn't exist, fall back to nix profile bundle. (This is a scenario of non-NixOS linux with non-conventional system bundle location, or when running on macOS without nix-darwin.)

Regardless, you can still set the above mentioned variables at will. This doesn't change.

---

Which exact behavior of what is listed above do you find objectionable?
