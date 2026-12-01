From: "quentinmit" <quentinmit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/telegraf: pkgs.formats.toml in 26.11 generates TOML that Telegraf rejects
Date: Tue, 01 Dec 2026 02:51:50 +0000
Message-ID: <595743.c7299073398@nixpkgs.nixlore.dev>
In-Reply-To: <595743@nixpkgs.nixlore.dev>
References: <595743@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/595743#issuecomment-7299073398
X-GitHub-Login: quentinmit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> yeah, i just meant i think either telegraf upstream or the nixos module should change. i think the behavior of `formats.toml` here is fine.

Sure; there were a few reasons I thought it might be appropriate to change `formats.toml`:

- This is a regression that could affect other downstream users as well. (It looks like telegraf uses a vendored copy of https://github.com/naoina/toml as a parsing library; presumably other software that uses that library could also manifest the same bug.)
- `formats.toml` has a test suite that appears to guarantee output stability, but multiline strings are not included in that test suite.
- Reverting this change and always serializing multiline strings as an escaped single-line string doesn't cause a regression for other consumers.
- It might be easier to unconditionally change or add an option to change `formats.toml`'s behavior than to add a bespoke serializer to the telegraf nixos module.

But it's not obvious to me exactly what guarantees `formats.toml` was trying to make.

It would be great to fix upstream Telegraf, but that might be difficult (changing their parsing behavior could have unintended consequences, parsers are complicated code, and any such change might take a long time to make it into a release and back into NixOS).
