From: "hsjobeki" <hsjobeki@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/20] various: lib usage improvements - prefer `removeAttrs` over `filterAttrs`
Date: Mon, 27 Oct 2025 10:00:34 +0000
Message-ID: <455787.r3382634142@nixpkgs.nixlore.dev>
In-Reply-To: <455787@nixpkgs.nixlore.dev>
References: <455787@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/455787#pullrequestreview-3382634142
X-GitHub-Login: hsjobeki
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Found two logic mistakes. Otherwise lgtm.

I also looked into time complexity `O` and i think (corect my if i am wrong):

`O(m log m)` is the time complexity for `filterAttrs`
That is because it is implemented using `removeAttrs` which has `O(n log m)` and therefore its the dominant term. Replacing simple usages helps code clarity and removes a little bit of static eval overhead. Nice work therefore :+1:
