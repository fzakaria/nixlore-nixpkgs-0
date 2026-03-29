From: "bobby285271" <bobby285271@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_webkitgtk=5F6=5F0:_2.52.0_=E2=86=92_2.52.1?=
Date: Sun, 29 Mar 2026 02:29:56 +0000
Message-ID: <504373.c4149265732@nixpkgs.nixlore.dev>
In-Reply-To: <504373@nixpkgs.nixlore.dev>
References: <504373@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/504373#issuecomment-4149265732
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The _4_1 build fails:

```
/build/webkitgtk-2.52.1/Source/WebKit/WebProcess/InjectedBundle/API/gtk/DOM/WebKitDOMDOMWindow.cpp:1085:10: error: variable has incomplete type 'void'
 1085 |     auto result = handler->postMessage(*globalObject, toJS(globalObject, jsStringValue), adoptRef(*(promise.leakRef())));
      |          ^
1 error generated.
```

----


Hmm, weird. The failure is exactly https://bugs.webkit.org/show_bug.cgi?id=310915, but https://github.com/WebKit/WebKit/commit/40c315ca7b3ad6ae5c98d72a6927b3a75b43cb46 is already part of the `webkitgtk-2.52.1` tag

edit: fetchpatch applies so I assume it is not in the tarball...
