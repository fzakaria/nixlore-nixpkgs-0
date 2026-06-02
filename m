From: "amarshall" <amarshall@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: bitwarden-desktop depends on EOL electron
Date: Tue, 02 Jun 2026 03:00:12 +0000
Message-ID: <526914.c4598327460@nixpkgs.nixlore.dev>
In-Reply-To: <526914@nixpkgs.nixlore.dev>
References: <526914@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/526914#issuecomment-4598327460
X-GitHub-Login: amarshall
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yup, this is an upstream issue, and will not be fixed until upstream does so.

One possible (but not necessarily recommended) workaround to be done in one’s individual config would be:

1. Updating `permittedInsecurePackages` to allow using EOL Electron (accepting the risk).
2. Optionally, adding an overlay e.g. `bitwarden-desktop = prev.bitwarden-desktop.override { electron_39 = final.electron_39-bin; };` to avoid having to build Electron from source.

FWIW the risk is effectively the same as changing to obtain bitwarden-desktop from some other source (since it will use the same EOL, insecure Electron).
