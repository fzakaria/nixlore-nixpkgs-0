From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] x42-plugins: remove gtk2
Date: Sun, 05 Oct 2025 12:20:17 +0000
Message-ID: <448751.r3302374507@nixpkgs.nixlore.dev>
In-Reply-To: <448751@nixpkgs.nixlore.dev>
References: <448751@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/448751#pullrequestreview-3302374507
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Diff lgtm, however i will leave testing for @orivej because i am not sure how to proceed.

There does not seems to have any issue with the generated shared objects, looking at
```sh
find results/x42-plugins-x86_64-linux/lib -type f -name "*.so" \
  | xargs -i sh -c "echo {}; ldd {}"
```

Every binaries at telling me that i am missing the jack server:
```
Cannot connect to server socket err = No such file or directory
Cannot connect to server request channel
jack server is not running or cannot be started
JackShmReadWritePtr::~JackShmReadWritePtr - Init not done for -1, skipping unlock
JackShmReadWritePtr::~JackShmReadWritePtr - Init not done for -1, skipping unlock
jack_client_open() failed, status = 0x11
Unable to connect to JACK server
cannot connect to JACK.
bye.
sh: line 1: xmessage: command not found
```

PS: maybe adding `xmessage` could be nice?

Reviewed-by: Sigmanificient <Sigmanificient@users.noreply.github.com>
