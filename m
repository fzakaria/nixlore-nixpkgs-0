From: "Sveske-Juice" <Sveske-Juice@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/syncthing: does not accept key and cert per sops
Date: Sun, 27 Jul 2025 23:16:16 +0000
Message-ID: <428930.c3124785498@nixpkgs.nixlore.dev>
In-Reply-To: <428930@nixpkgs.nixlore.dev>
References: <428930@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/428930#issuecomment-3124785498
X-GitHub-Login: Sveske-Juice
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If you look at the code flow at https://github.com/syncthing/syncthing/blob/main/lib/syncthing/utils.go#L54

Then it can fail in 2 places - either `tls.LoadX509KeyPair(certFile, keyFile)` or in `GenerateCertificate`. Checking if "Generating key and certificate for %s..." gets printed or not should determine where it fails
