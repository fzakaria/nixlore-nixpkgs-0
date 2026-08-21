From: "wucke13" <wucke13@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/traccar: traccar settings serializer does not properly escape stuff for the XML
Date: Fri, 21 Aug 2026 21:15:27 +0000
Message-ID: <477548.c5375496736@nixpkgs.nixlore.dev>
In-Reply-To: <477548@nixpkgs.nixlore.dev>
References: <477548@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/477548#issuecomment-5375496736
X-GitHub-Login: wucke13
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@frederictobiasc This is still broken on 26.05, despite what the bot says.

EDIT And on NixOS unstable.

Also your suggestion about the `\` doesn't work;

- Single `\` results in `FactoryArg` being completely absent
- Double `\` results in `\$FactoryArg` in the final string. Also the XML generator does not do proper XML encoding for things like `&`.

I think, the XML encoder is fundamentally broken. The proper way would be not using `envsubst`, but rather generating two XML files and using xmlstarlet or something alike to join them.
