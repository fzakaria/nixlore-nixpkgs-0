From: "nicegamer7" <nicegamer7@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ente-web: 1.2.22 -> 1.3.10
Date: Wed, 28 Jan 2026 00:33:17 +0000
Message-ID: <482769.c3808284860@nixpkgs.nixlore.dev>
In-Reply-To: <482769@nixpkgs.nixlore.dev>
References: <482769@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/482769#issuecomment-3808284860
X-GitHub-Login: nicegamer7
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Some notes:
- I ran the NixOS tests and found a mistake. I missed inheriting `sourceRoot` in the `vendorCargoDeps` call, and this was causing some of the web apps to fail building. This is fixed now, though I'm not sure why it wasn't causing a problem on the photos app
- I tested the photos app by setting `NEXT_PUBLIC_ENTE_ENDPOINT` in the `env` attribute set, it works well
- The Wasm code is not currently being used in any of the web apps. The only place it's being used, it's being guarded by a flag (https://github.com/ente-io/ente/blob/93ee186e5fa66f1606809e4c01d1c2360e209ff8/web/apps/photos/src/pages/index.tsx#L55)
