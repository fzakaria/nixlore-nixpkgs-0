From: "Scrumplex" <Scrumplex@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] baballonia: init at 1.1.0.8
Date: Sun, 16 Nov 2025 12:08:08 +0000
Message-ID: <459868.c3538681064@nixpkgs.nixlore.dev>
In-Reply-To: <459868@nixpkgs.nixlore.dev>
References: <459868@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/459868#issuecomment-3538681064
X-GitHub-Login: Scrumplex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`$out/bin` has a bunch of random libraries, that should probably be moved to `$out/lib`. Note that fixupPhase will make sure that they are still linked correctly (if they are dynamically linked in the first place).

When trying to run the main binary (`Babbalonia.Desktop`, which now doesn't match `mainProgram` anymore), I get the following error on startup:

```
The application to execute does not exist: '/nix/store/gwxwdigrjbh2wldgv4rc3hkfnw61p3gv-baballonia-1.1.0.8/lib/baballonia/Baballonia.Desktop.dll'.
```

Seems like moving all `.dll`s breaks things here :/
