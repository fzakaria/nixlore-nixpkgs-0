From: "hukasu" <hukasu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Have `services.ratbagd` create a folder on `.local` for custom devices and add path to `XDG_DATA_DIRS`
Date: Sat, 27 Dec 2025 00:16:28 +0000
Message-ID: <474338.c3693506926@nixpkgs.nixlore.dev>
In-Reply-To: <474338@nixpkgs.nixlore.dev>
References: <474338@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/474338#issuecomment-3693506926
X-GitHub-Login: hukasu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

fair

OP:
```
I'm trying to use piper on my Steelseries Aerox 3 mouse but I need to put a .device file into libratbag for it to work. I've made the .device file and I know where the file needs to go (/nix/store/libratbag/share/libratbag/) but I don't know how to actually put the file in there. I have libratbag enabled through the setting
`services.ratbagd.enable`
```

NobbZ:
```
As I already said earlier, it should be totally fine to have it in a XDG_DATA_DIRS it sees and has access to.
And if it doesn't work, overriding and copying it during postInstall is about the only option I see
```

Max:
```
you're not supposed to write to an existing directory, rather make your own and then add it to the XDG_DATA_DIRS env var visible to ratbagd
```

i did not copy the full conversation, just the messages i feel are relevant
