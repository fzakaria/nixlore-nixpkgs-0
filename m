From: "acid-bong" <acid-bong@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] goredo: 2.6.0 -> 2.10.0, modernize, update homepage and source URL
Date: Sun, 27 Sep 2026 17:28:04 +0000
Message-ID: <527897.c5858103895@nixpkgs.nixlore.dev>
In-Reply-To: <527897@nixpkgs.nixlore.dev>
References: <527897@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/527897#issuecomment-5858103895
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

and nope, this patch didn't help:
```diff
+    substituteInPlace t/apenwarr/105-sympath/all.do \
+      --replace-fail "env pwd" "pwd"
```

orig:
```
rm -f src
: >src

for iter in 10 20; do
	rm -rf y
	rm -f x *.dyn static
	mkdir y
	: >y/static
	ln -s . y/x

	(
		cd y/x/x/x/x/x
		IFS=$(printf '\n')
		_pwd=$(env pwd)
		redo-ifchange static x/x/x/static $PWD/static \
			$_pwd/static /etc/passwd
		# goredo: that symlink path is not resolving even at OS level
		# redo-ifchange $PWD/../static 2>/dev/null && exit 35
		redo-ifchange 1.dyn x/x/x/2.dyn $PWD/3.dyn \
			 $PWD/../4.dyn $_pwd/5.dyn
	)
	[ -e y/1.dyn ] || exit $((iter + 1))
	[ -e y/2.dyn ] || exit $((iter + 2))
	[ -e y/3.dyn ] || exit $((iter + 3))
	# [ -e 4.dyn ]   || exit $((iter + 4))
	[ -e y/5.dyn ] || exit $((iter + 5))
done
```
