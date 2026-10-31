From: "merura" <merura@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] services.xray: add settingsExtension option for YAML and TOML config support
Date: Sat, 31 Oct 2026 09:13:09 +0000
Message-ID: <449561.c6541555568@nixpkgs.nixlore.dev>
In-Reply-To: <449561@nixpkgs.nixlore.dev>
References: <449561@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/449561#issuecomment-6541555568
X-GitHub-Login: merura
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You're right, for `settings` the serialisation format makes no difference, the generated file is never read by humans and TOML only adds the null limitation. The actual problem was `settingsFile`: the module always mounts it as `config.json`, so a YAML/TOML file gets parsed as JSON and fails, because xray picks the parser from the extension.

I opened #581315 instead: no new option, `settings` stays JSON, and for `settingsFile` the format is taken from its file extension (falling back to JSON).
