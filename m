From: "BerriJ" <BerriJ@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: clevis: clevis-decrypt-tang fails during boot due to "curl: command not found"
Date: Mon, 16 Feb 2026 09:14:00 +0000
Message-ID: <490395.c3907284907@nixpkgs.nixlore.dev>
In-Reply-To: <490395@nixpkgs.nixlore.dev>
References: <490395@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/490395#issuecomment-3907284907
X-GitHub-Login: BerriJ
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think you are right, and #382585 caused this. For me this occured when updating my flake.lock yesterday:

```sh
    'github:nixos/nixpkgs/d6c71932130818840fc8fe9509cf50be8c64634f?narHash=sha256-ub1gpAONMFsT/GU2hV6ZWJjur8rJ6kKxdm9IlCT0j84%3D' (2026-02-08)
  → 'github:nixos/nixpkgs/a82ccc39b39b621151d6732718e3e250109076fa?narHash=sha256-gf2AmWVTs8lEq7z/3ZAsgnZDhWIckkb%2BZnAo5RzSxJg%3D' (2026-02-13)
```

And we can easily confirm that the mentioned PR is within the two commits.

```
git log d6c71932130818840fc8fe9509cf50be8c64634f..a82ccc39b39b621151d6732718e3e250109076fa --grep="#382585"
```

@SuperSandro2000 @ck3d could you look into this?
