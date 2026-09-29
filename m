From: "m1cr0man" <m1cr0man@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/acme: `acme-order-renew-<domain>.service` fails due to transitive dependency failing
Date: Tue, 29 Sep 2026 22:54:10 +0000
Message-ID: <568267.c5900608343@nixpkgs.nixlore.dev>
In-Reply-To: <568267@nixpkgs.nixlore.dev>
References: <568267@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/568267#issuecomment-5900608343
X-GitHub-Login: m1cr0man
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is a design bug in how we assure that there are no race conditions in account creation. I don't think we can outright solve the issue for all bad renewals - we cannot implement the unit generation such that 1 cert is allowed to fail. What might be reasonable is to add some sort of check if the account already exists so that `acme-account-*.target` does not need to wait on an actual cert renewal service.
