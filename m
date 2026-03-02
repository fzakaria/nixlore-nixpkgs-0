From: "kanashimia" <kanashimia@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/security.acme: add settings to enable external account binding
Date: Mon, 02 Mar 2026 04:38:22 +0000
Message-ID: <491332.c3982005999@nixpkgs.nixlore.dev>
In-Reply-To: <491332@nixpkgs.nixlore.dev>
References: <491332@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/491332#issuecomment-3982005999
X-GitHub-Login: kanashimia
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@m1cr0man

> all env vars can be suffixed this way

No.
```
› lego --version
lego version 4.31.0 linux/amd64

› lego --server https://localhost:8080/dir -d localhost --tls-skip-verify --http -a run                        
2026/03/02 06:06:32 Server requires External Account Binding. Use --eab with --kid and --hmac.

› echo HjudV5qnbreN-n9WyFSH-t4HXuEx_XFen45zuxY-G1h6fr74V3cUM_dVlwQZBWmc > hmac

› LEGO_EAB=1 LEGO_EAB_KID=kid-3 LEGO_EAB_HMAC_FILE=$PWD/hmac lego --server https://localhost:8080/dir -d localhost --tls-skip-verify --http -a run
2026/03/02 06:07:44 No key found for account noemail@example.com. Generating a P256 key.
2026/03/02 06:07:44 Saved key to .lego/accounts/localhost_8080/noemail@example.com/keys/noemail@example.com.key
2026/03/02 06:07:44 Requires arguments --kid and --hmac.

› LEGO_EAB=1 LEGO_EAB_KID=kid-3 LEGO_EAB_HMAC=$(< $PWD/hmac) lego --server https://localhost:8080/dir -d localhost --tls-skip-verify --http -a run
!!!! HEADS UP !!!!

Your account credentials have been saved in your
configuration directory at ".lego/accounts".

You should make a secure backup of this folder now. This
configuration directory will also contain certificates and
private keys obtained from the ACME server so making regular
backups of this folder is ideal.
2026/03/02 06:07:51 [INFO] [localhost] acme: Obtaining bundled SAN certificate
2026/03/02 06:07:51 [INFO] [localhost] AuthURL: https://localhost:8080/authZ/bhpu2mjmNY1f-6Lv80qxwM_htxJp4TrP-1PGfJSt2H4
2026/03/02 06:07:51 [INFO] [localhost] acme: Could not find solver for: tls-alpn-01
2026/03/02 06:07:51 [INFO] [localhost] acme: use http-01 solver
2026/03/02 06:07:51 [INFO] [localhost] acme: Trying to solve HTTP-01
2026/03/02 06:07:51 [INFO] Deactivating auth: https://localhost:8080/authZ/bhpu2mjmNY1f-6Lv80qxwM_htxJp4TrP-1PGfJSt2H4
2026/03/02 06:07:51 Could not obtain certificates:
	error: one or more domains had a problem:
[localhost] [localhost] acme: error presenting token: could not start HTTP server for challenge: listen tcp :80: bind: permission denied
```
It is something that is allowed for DNS provider options, but not for the CLI options as of right now, due to how they implemented it.

Could be a mistake on the testing part, as I mentioned EAB credentials are only needed during initial account creation, as per ACME specifications, and if they are already saved in the .lego state dir then passing kid and hmac key more so isn't required, specifying LEGO_EAB_HMAC_FILE is the same as not specifying anything.

Sorry if I was too harsh in calling this a slop, but you understand right?

> Perhaps the best thing to do is document the solution in the NixOS manual.

Yeah that would be good.
