From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/acme: fix ReadWritePaths for acme-${domain}.service
Date: Mon, 22 Dec 2025 10:19:08 +0000
Message-ID: <473073.c3681402016@nixpkgs.nixlore.dev>
In-Reply-To: <473073@nixpkgs.nixlore.dev>
References: <473073@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/473073#issuecomment-3681402016
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> A test fails, and I don't understand why:

The problem was overlapping paths in ReadWritePaths=. Fixed by filtering out subdirs of existing "/var/lib/acme" entry.
