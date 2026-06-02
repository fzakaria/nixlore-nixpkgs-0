From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/services/networking/wpa_supplicant.nix: failed chown due to Read-only file system
Date: Tue, 02 Jun 2026 12:25:11 +0000
Message-ID: <526488.c4602347318@nixpkgs.nixlore.dev>
In-Reply-To: <526488@nixpkgs.nixlore.dev>
References: <526488@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/526488#issuecomment-4602347318
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> just imperative.conf, no? maybe the directory itself so it can create imperative.conf?

Yes, the directory too because it first creates an imperative.conf.tmp and then atomically swaps them.

> and should leave other files alone -- complaining if it can't read them, but not taking any corrective action. I think this is overall less surprising behaviour.

I think a non-recursive chown on the directory and imperative.conf should be enough, yes.


> "there's a directory /etc/wpa_supplicant, but you can't put your wpa_supplicant.conf in there" pretty counterintuitive

Well, wpa_supplicant.conf has been explicitely deprecated. So, if I understand your setup, you should have just renamed it to imperative.conf, not put into `extraConfigFiles`.
