From: "dstremur" <dstremur@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gnupg_25_experimental: init at 2.5.24
Date: Sun, 06 Dec 2026 07:47:53 +0000
Message-ID: <515601.c7453920790@nixpkgs.nixlore.dev>
In-Reply-To: <515601@nixpkgs.nixlore.dev>
References: <515601@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/515601#issuecomment-7453920790
X-GitHub-Login: dstremur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@peti @stigtsp

I think we can resolve this with a simple compromise.

Here's what I propose:

1. Rename the package from `gnupg_25_experimental` to `gnupg_25`.
2. Keep the existing `gnupg` 2.4.x package as the default.
3. Update the package description to remove the experimental classification and add a note in the long description explaining the potential OpenPGP interoperability issues, particularly regarding post-quantum cryptography formats.

I think we should still inform potential users about possible incompatibilities, particularly when using the post-quantum cryptography implementation.

This way, users can explicitly choose GnuPG 2.5, while being made aware of the potential compatibility implications.

Would this be an acceptable compromise?


Here are my suggestions for the meta.attributes 

```nix 
description = "Modern release of the GNU Privacy Guard, a GPL OpenPGP implementation";

longDescription = ''
      The GNU Privacy Guard (GnuPG) is a free implementation of the
      OpenPGP standard. It allows you to encrypt and sign your data
      and communication, and provides a versatile key management
      system as well as access modules for public key directories.
      GnuPG is a command-line tool with features for easy integration
      with other applications. A wealth of frontend applications and
      libraries are available. GnuPG also provides support for S/MIME.

      Note: GnuPG 2.5.x includes post-quantum cryptography (PQC)
      functionality. Interoperability of its PQC algorithms and
      associated key and message formats with other OpenPGP
      implementations is not guaranteed. Do not assume that PQC
      keys or messages created with GnuPG can be exchanged with
      other implementations. Verify interoperability with your
      intended communication partners before relying on these features.
    '';
```
