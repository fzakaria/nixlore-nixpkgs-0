From: "malled2002" <malled2002@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: jameica: Migration Issues with plugin "hibiscus" from 2.10 to 2.12
Date: Sat, 31 Jan 2026 16:06:55 +0000
Message-ID: <469580.c3828764606@nixpkgs.nixlore.dev>
In-Reply-To: <469580@nixpkgs.nixlore.dev>
References: <469580@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/469580#issuecomment-3828764606
X-GitHub-Login: malled2002
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I also had this `java.sql.SQLException: database table not found: VERSION` error.

Resolved  by manually dump the old (1.4.999) h2 database (hibiscus.h2.db) into an .sql file
and importing it into the new (2.3.232) h2 database (hibiscus.mv.db) format.

I may be wrong, but presumably the H2 driver should continue to be used in version 1.4.999, as upstream has only just prepared the automatic migration to 2.3.232.  [eb5d0b4](https://github.com/willuhn/jameica/commit/eb5d0b49852b7ab455b9b97442922d577a82e59c)
