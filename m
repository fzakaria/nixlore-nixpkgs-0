From: "mayanayza" <mayanayza@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] netvisor: init at 0.11.1
Date: Mon, 24 Nov 2025 23:59:59 +0000
Message-ID: <460039.c3573208236@nixpkgs.nixlore.dev>
In-Reply-To: <460039@nixpkgs.nixlore.dev>
References: <460039@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/460039#issuecomment-3573208236
X-GitHub-Login: mayanayza
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks! I added a few comments in the PR, summarizing here:

Daemon
- No longer uses server_target and server_port as of v0.10.0, now uses server_url which is a complete URL string for the server
- Also needs a mode parameter (Push or Pull)

Additional daemon config reference: https://github.com/mayanayza/netvisor/blob/main/docs/CONFIGURATION.md#daemon-configuration

Server
- Needs a public_url parameter
- Should add optional parameters for OIDC and SMTP related features
- public_hostname and public_port variables are only needed if UI is being served on a different domain from API, which seems unlikely in this type of environment, so would recommend using the default values and having these be optional

Additional server config reference: https://github.com/mayanayza/netvisor/blob/main/docs/CONFIGURATION.md#server-configuration
