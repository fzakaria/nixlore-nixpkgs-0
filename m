From: "gshpychka" <gshpychka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/recyclarr: use 'LoadCredential'
Date: Sat, 22 Nov 2025 17:08:58 +0000
Message-ID: <460309.c3566895313@nixpkgs.nixlore.dev>
In-Reply-To: <460309@nixpkgs.nixlore.dev>
References: <460309@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/460309#issuecomment-3566895313
X-GitHub-Login: gshpychka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For those whose recyclarr config broke as a result of the change:

Replace
`api_key._secret = "/run/credentials/recyclarr.service/sonarr-api-key";`
with
`api_key._secret = config.sops.secrets.sonarr-api-key.path;`

And get rid of the service override with `LoadCredential`. It's much simpler now.

https://github.com/gshpychka/dotfiles/commit/775cbd49ede00577e71a83de6eb7b38c5ec6ad77
