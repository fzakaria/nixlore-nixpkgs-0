From: "jian-lin" <jian-lin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/kanata: the module does not allow providing more than one config per keyboard
Date: Tue, 30 Dec 2025 13:49:38 +0000
Message-ID: <475179.c3699407494@nixpkgs.nixlore.dev>
In-Reply-To: <475179@nixpkgs.nixlore.dev>
References: <475179@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/475179#issuecomment-3699407494
X-GitHub-Login: jian-lin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This issue requests that the nixos module `services.kanata` supports multiple config files for one keyboard, which is a feature [added][1] in kanata-1.2.0.

A good support needs a large refactor in `services.kanata`, which I do not have a clear vision yet.  In addition, I do not have the motivation to implement it myself.

A basic level support already exists in `services.kanata`: you can use `services.kanata.keyboards.<name>.extraArgs` to pass `--cfg another.cfg --cfg yet-another.cfg` to kanata.  The first config file is `services.kanata.keyboards.<name>.configFile` and you can modify that to generate other config files.

---

BTW, I think the right way to support your specific use case (disabling chord feature in kanata temporarily) is to implement that in kanata proper.

[1]: https://github.com/jtroo/kanata/pull/292
