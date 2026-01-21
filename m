From: "sarahec" <sarahec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: firebase-tools: note: candidate expects 1 argument, 4 provided
Date: Wed, 21 Jan 2026 19:35:05 +0000
Message-ID: <478586.c3780788954@nixpkgs.nixlore.dev>
In-Reply-To: <478586@nixpkgs.nixlore.dev>
References: <478586@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/478586#issuecomment-3780788954
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We had a similar issue six months ago: #369813

In fact, it's the same version of `re2` failing, [1.18.0](https://github.com/firebase/firebase-tools/blob/ac7ca0b80582b04006b0be09aed19c6c2952235f/npm-shrinkwrap.json#L18241C5-L18252C7):
```json
    "node_modules/re2": {
      "version": "1.18.0",
      "resolved": "https://registry.npmjs.org/re2/-/re2-1.18.0.tgz",
      "integrity": "sha512-MoCYZlJ9YUgksND9asyNF2/x532daXU/ARp1UeJbQ5flMY6ryKNEhrWt85aw3YluzOJlC3vXpGgK2a1jb0b4GA==",
      "hasInstallScript": true,
      "optional": true,
      "dependencies": {
        "install-artifact-from-github": "^1.3.1",
        "nan": "^2.17.0",
        "node-gyp": "^9.3.0"
      }
    },
```
