From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pkgs.formats.configobj: init
Date: Tue, 16 Jun 2026 09:34:57 +0000
Message-ID: <531952.c4717049580@nixpkgs.nixlore.dev>
In-Reply-To: <531952@nixpkgs.nixlore.dev>
References: <531952@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/531952#issuecomment-4717049580
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I reverted to the generic serializable value type for `ConfigObj` and added explicit edge-case coverage so the supported contract is clearer:

- Added a nullable case: `null` values are accepted and serialized as `None`.
- Added an invalid-value case: functions are rejected by type checking.

I kept the any-serializable-value direction because arbitrary JSON-like data is representable in `ConfigObj` (including nullability), and this behavior is now explicitly tested.
