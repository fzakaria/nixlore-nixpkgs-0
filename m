From: "Mellowchan" <Mellowchan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: prosody: TLS got broken after updating to 25.11
Date: Sun, 28 Sep 2025 23:02:23 +0000
Message-ID: <445565.c3344372734@nixpkgs.nixlore.dev>
In-Reply-To: <445565@nixpkgs.nixlore.dev>
References: <445565@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/445565#issuecomment-3344372734
X-GitHub-Login: Mellowchan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So solved the issue. It seems the culprit was bump of prosody to version 13.

For 'legacy' reasons I was improting the certs with `prosodyctl -root cert import /path/to/cert` and then restarting the prosody service, which worked for years until Nixos 25.11 with prosody 13. 
Weirdly enough neither clients and neither prosody complained about the cert itself if imported with prosodyctl but instead I got 'generic' ssl errors. 

Solution: In prosody 13 on Nixos 25.11 I had to define import of cert with `services.prosody.ssl` in nix configuration to make it work.
