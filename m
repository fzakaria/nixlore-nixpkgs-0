From: "kanashimia" <kanashimia@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/security.acme: add settings to enable external account binding
Date: Sun, 01 Mar 2026 10:13:41 +0000
Message-ID: <491332.r3871843574@nixpkgs.nixlore.dev>
In-Reply-To: <491332@nixpkgs.nixlore.dev>
References: <491332@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/491332#pullrequestreview-3871843574
X-GitHub-Login: kanashimia
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is a slop.
You hardcode TLS-ALPN challenge for no reason here.
You add an option for a key id, even though key id is different for each hmac and is only needed during an account registration.
You mention LEGO_EAB_HMAC_FILE env var which isn't even used by Lego!

It is already possible to use EAB like you want with a config that looks something like this:
```nix
security.acme.certs.<name>.extraLegoFlags = [ "--eab" "--tls" ];
security.acme.certs.<name>.environmentFile =
	"/path/to/the/file/that/contains/the/following/credential/slop:";
	# LEGO_EAB_KID="xxx";
	# LEGO_EAB_HMAC="xxx";
```
