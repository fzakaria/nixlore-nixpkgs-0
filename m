From: "toonn" <toonn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] quickmem: 0.3.0 -> 1.0.0
Date: Mon, 20 Jul 2026 11:08:41 +0000
Message-ID: <535045.c5021560890@nixpkgs.nixlore.dev>
In-Reply-To: <535045@nixpkgs.nixlore.dev>
References: <535045@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/535045#issuecomment-5021560890
X-GitHub-Login: toonn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Adding the teams and squashing some commits now causes many build failures again, marking as draft until I can resolve these.

I'm also going to suggest switch from nix-update-script to gitUpdater because upstream always tags releases but doesn't always use GitLab's Releases mechanism.

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 535045`
Commit: `2b29ce83363ce893b4ae71614d84df361a3289d8`

---
### `x86_64-linux`

  :x: 6 packages failed to build:

- arpa2-leaf
- kip
- lillydap
- quick-sasl
- quickder
- tlspool

  :white_check_mark: 1 package built:

- quickmem

---

quickder
<pre>  File &quot;&lt;frozen importlib._bootstrap&gt;&quot;, line 491, in _call_with_frames_removed
  File &quot;/build/source/build/python/lib/python/arpa2/__init__.py&quot;, line 4, in &lt;module&gt;
    __import__(&#x27;pkg_resources&#x27;).declare_namespace(__name__)
    ~~~~~~~~~~^^^^^^^^^^^^^^^^^
  File &quot;/build/source/build/python/lib/python/arpa2/__init__.py&quot;, line 4, in &lt;module&gt;
    __import__(&#x27;pkg_resources&#x27;).declare_namespace(__name__)
    ~~~~~~~~~~^^^^^^^^^^^^^^^^^
ModuleNotFoundError: No module named &#x27;pkg_resources&#x27;
ModuleNotFoundError: No module named &#x27;pkg_resources&#x27;
make[2]: *** [arpa2/CMakeFiles/KIP-Service_asn1_h.dir/build.make:73: arpa2/quick-der/KIP-Service.h] Error 1
make[1]: *** [CMakeFiles/Makefile2:2894: arpa2/CMakeFiles/KIP-Service_asn1_h.dir/all] Error 2
make[2]: *** [rfc/CMakeFiles/rfc5805_asn1_h.dir/build.make:73: rfc/quick-der/rfc5805.h] Error 1
make[1]: *** [CMakeFiles/Makefile2:2692: rfc/CMakeFiles/rfc5805_asn1_h.dir/all] Error 2
make[2]: *** [rfc/CMakeFiles/rfc5280_asn1_h.dir/build.make:73: rfc/quick-der/rfc5280.h] Error 1
make[1]: *** [CMakeFiles/Makefile2:2628: rfc/CMakeFiles/rfc5280_asn1_h.dir/all] Error 2
make[2]: *** [arpa2/CMakeFiles/SASL-RealmCrossover_asn1_h.dir/build.make:73: arpa2/quick-der/SASL-RealmCrossover.h] Error 1
make[1]: *** [CMakeFiles/Makefile2:3150: arpa2/CMakeFiles/SASL-RealmCrossover_asn1_h.dir/all] Error 2
make[2]: *** [rfc/CMakeFiles/rfc7292_asn1_h.dir/build.make:73: rfc/quick-der/rfc7292.h] Error 1
make[1]: *** [CMakeFiles/Makefile2:2756: rfc/CMakeFiles/rfc7292_asn1_h.dir/all] Error 2
make: *** [Makefile:166: all] Error 2</pre>
