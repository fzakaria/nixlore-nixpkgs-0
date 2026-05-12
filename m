From: "username-generic" <username-generic@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] flightcore: init at 3.2.2
Date: Tue, 12 May 2026 09:25:27 +0000
Message-ID: <506992.c4429107001@nixpkgs.nixlore.dev>
In-Reply-To: <506992@nixpkgs.nixlore.dev>
References: <506992@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/506992#issuecomment-4429107001
X-GitHub-Login: username-generic
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@DrTeagle With a fresh cache and a crummy WiFi connection, the command `nix-shell -p flightcore -I nixpkgs=<path/to/local/fork>` takes around 25 minutes to complete on my 9 years old Ultrabook i5 CPU.

In case you want to add the package to your NixOS config ahead of this PR getting merged, you may copy the introduced `package.nix` and `override-tauri.config.json` files to somewhere within your config, and then import them like this:
```nix
environment.systemPackages = [
  (pkgs.callPackage ./path/to/flightcore/package.nix { })
];
```
