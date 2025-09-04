From: "ungeskriptet" <ungeskriptet@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/sshwifty: init module and test
Date: Thu, 04 Sep 2025 06:46:22 +0000
Message-ID: <437851.rc2321017053@nixpkgs.nixlore.dev>
In-Reply-To: <437851.rc2320820837@nixpkgs.nixlore.dev>
References: <437851@nixpkgs.nixlore.dev> <437851.rc2320820837@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/437851#discussion_r2321017053
X-GitHub-Login: ungeskriptet
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/web-apps/sshwifty.nix b/nixos/tests/web-apps/sshwifty.nix

The way Sshwifty does auth is a bit complicated, as it requires the client/JavaScript to calculate a key based on a header from the server. (See https://github.com/nirui/sshwifty/blob/316fd8fe530c3d7db4d139a1798215fcd9b23617/ui/app.js#L286).

While not impossible to test using e.g. a custom Python script, I would worry that the upstream auth code could change which would cause the test/custom script to fail. If that is fine for Nixpkgs, I could try looking into it and adding support for testing auth in a separate PR as I would require some time to implement this, but for now I would like to have this merged as is.
