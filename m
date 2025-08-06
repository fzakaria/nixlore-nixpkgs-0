From: "PatrickDaG" <PatrickDaG@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] actual-server: 25.7.1 -> 25.8.0
Date: Wed, 06 Aug 2025 18:30:55 +0000
Message-ID: <430873.c3161174932@nixpkgs.nixlore.dev>
In-Reply-To: <430873@nixpkgs.nixlore.dev>
References: <430873@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/430873#issuecomment-3161174932
X-GitHub-Login: PatrickDaG
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think it's okay to not built `protoc-gen-js` as far as I can see its only downloading the `js-protoc` protobuf generator binary, which is think we don't need as I think they commit the [generated files](https://github.com/actualbudget/actual/blob/master/packages/crdt/src/proto/sync_pb.ts).
Thats a lot of thinking without a lot of knowing, but if it works it works.

Two nitpicks, maybe add a comment as to why the patch is needed/and why it is okay to do without breaking the built, so if it ever breaks people know if it might be at fault.

Second maybe instead of a patch use jq to add the key to `package.json` which would prevent the fix from breaking on every `package.json` change.
