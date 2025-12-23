From: "gshpychka" <gshpychka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/recyclarr: use 'LoadCredential'
Date: Tue, 23 Dec 2025 12:34:35 +0000
Message-ID: <460309.c3686494222@nixpkgs.nixlore.dev>
In-Reply-To: <460309@nixpkgs.nixlore.dev>
References: <460309@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/460309#issuecomment-3686494222
X-GitHub-Login: gshpychka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@ambroisie apologies it took so long. After reverting the commit I linked above, rebuilding, and restarting the service, it fails with this in the journal:

> Dec 23 14:32:54 hoard systemd[1]: Starting Recyclarr Service...
Dec 23 14:32:54 hoard (re-start)[36630]: recyclarr.service: Failed to set up credentials: Protocol error
Dec 23 14:32:54 hoard (re-start)[36630]: recyclarr.service: Failed at step CREDENTIALS spawning /nix/store/g9i4y28xm60jd0hhdqvhnljb7cmqygw3-unit-script-recyclarr-pre-start/bin/recyclarr-pre-start: Protocol error
Dec 23 14:32:54 hoard systemd[1]: recyclarr.service: Control process exited, code=exited, status=243/CREDENTIALS
Dec 23 14:32:54 hoard systemd[1]: recyclarr.service: Failed with result 'exit-code'.
Dec 23 14:32:54 hoard systemd[1]: Failed to start Recyclarr Service.
