From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bustle: 0.11.0 -> 0.12.0
Date: Sat, 26 Jul 2025 07:49:35 +0000
Message-ID: <428409.c3121465361@nixpkgs.nixlore.dev>
In-Reply-To: <428409@nixpkgs.nixlore.dev>
References: <428409@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/428409#issuecomment-3121465361
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
(bustle:34889): Gtk-WARNING **: 15:44:39.758: Could not load image '___object_12___
                    ': Error opening file /home/aleksana/___object_12___
                    : No such file or directory
```

This warning was in the last version already. It doesn't lead to any errors, so let's still ignore it.

```
The value for the SHELL variable was not found in the /etc/shells file

This incident has been reported.
2025-07-26T07:44:58.848275Z  WARN bustle::monitor: Failed to read header bytes: Custom { kind: UnexpectedEof, error: "early eof" }
2025-07-26T07:44:58.848400Z ERROR bustle::window::imp: Failed to record system: Failed to start monitor
```

This is because nixpkgs-review modifying `SHELL`. After setting it to `/run/current-system/sw/bin/bash`, the system bus monitoring requests privilege correctly.
