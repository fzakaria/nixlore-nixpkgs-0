From: "Bert-Proesmans" <Bert-Proesmans@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/nginx: allow using `security.dhparams` via `sslDhparam = true`
Date: Sun, 31 May 2026 18:04:16 +0000
Message-ID: <452972.c4587590295@nixpkgs.nixlore.dev>
In-Reply-To: <452972@nixpkgs.nixlore.dev>
References: <452972@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/452972#issuecomment-4587590295
X-GitHub-Login: Bert-Proesmans
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Related, DHParam is scheduled for removal (https://github.com/NixOS/nixpkgs/commit/95a3a84e48202a8bc624edea5726794d703a3d91) in 26.11.
The deprecation notice informs users to stop using "DHE cipher suites". [^1] This implies removing certain key-exchange presets from the allowlist in servers (eg cipher suites in nginx), followed by removal of host configuration options related to `security.dhparams`.

[^1]: My own interpretation added: This change follows the TLSv1.3 standard but can also be applied to configurations that fallback to TLSv1.2. A robust follow-up would be to also disable TLSv1.2 compatibility in your server software.
