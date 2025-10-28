From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] various: fix eval
Date: Tue, 28 Oct 2025 17:28:09 +0000
Message-ID: <456501.c3457645814@nixpkgs.nixlore.dev>
In-Reply-To: <456501@nixpkgs.nixlore.dev>
References: <456501@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/456501#issuecomment-3457645814
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> How we can never encounter theese issues next time? How it is not catched by eval or ci

Eval deliberately runs without aliases enabled to ensure that aliases aren’t used in Nixpkgs, which means that issues in the aliases files themselves aren’t caught by CI but can cause issues for things like the update bot or end users.

NixOS tests are highly expensive to eval, so we can’t validate them on every PR before Hydra gets to them. (Hydra takes something like an hour to evaluate the entire NixOS jobset.)

Structured aliases will allow us to solve the first problem, but not the second.
