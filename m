From: "sikmir" <sikmir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_00/14]_hare,harec:_0.24.2_=E2=86=92_0.26.0,_adopt?=
Date: Sun, 01 Mar 2026 10:25:14 +0000
Message-ID: <495479.c3979700026@nixpkgs.nixlore.dev>
In-Reply-To: <495479@nixpkgs.nixlore.dev>
References: <495479@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/495479#issuecomment-3979700026
X-GitHub-Login: sikmir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 495479`
Commit: [`90b804beaac4055f731d20a32f83fd7aaef99189`](https://github.com/NixOS/nixpkgs/commit/90b804beaac4055f731d20a32f83fd7aaef99189) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/90b804beaac4055f731d20a32f83fd7aaef99189..pull/495479/head))
Merge: [`b758fe50e43ac140fa88f5f8529ab1e04259955a`](https://github.com/NixOS/nixpkgs/commit/b758fe50e43ac140fa88f5f8529ab1e04259955a)

Logs: https://github.com/sikmir/nixpkgs-review-gha/actions/runs/22541291722

---
### `x86_64-linux`

  :x: 12 packages failed to build:

- bonsai
- hareThirdParty.hare-compress
- hareThirdParty.hare-ev
- hareThirdParty.hare-json
- hareThirdParty.hare-png
- hareThirdParty.hare-ssh
- hareThirdParty.hare-toml
- haredo
- haredo.man
- himitsu
- treecat
- treecat.man

  :white_check_mark: 6 packages built:

- hare
- hare.man
- hareHook
- harec
- haredoc
- haredoc.man

---

Error logs: `x86_64-linux`

hareThirdParty.hare-compress
<pre>118 |		append(d.bufstart, b...);
    |	        ^

compress/flate/inflate.ha:124:9: error: Cannot ignore error here

124 |		append(d.hist, b[..n]...);
    |	        ^

compress/flate/inflate.ha:303:25: error: Cannot ignore error here

303 |				append(lens, c);
    |	                        ^

compress/flate/inflate.ha:322:25: error: Cannot ignore error here

322 |				append(lens, n);
    |	                        ^

/nix/store/qihhz65dp11y2yvcp9aka1v6kgwl4fp1-harec-0.26.0/bin/harec for compress::flate (/build/source/compress/flate) exited with status 4
make: *** [Makefile:17: check] Error 255</pre>

hareThirdParty.hare-ev
<pre>83 |		append(loop.dispatch, dispatch);
   |	                                      ^

ev/+linux/loop.ha:84:42: error: Argument type (nomem | *ev::ondispatch) is not assignable to parameter type nullable *opaque

84 |		return mkreq(&amp;do_cancel, dispatch);
   |	                                         ^

ev/+linux/loop.ha:158:19: error: Cannot ignore error here

158 |		sort::sort(loop.events[..nevent], size(rt::epoll_event), &amp;sort_events);
    |	                  ^

ev/+linux/signal.ha:39:32: error: Cannot ignore error here

39 |				static append(signals, sig);
   |	                               ^

/nix/store/qihhz65dp11y2yvcp9aka1v6kgwl4fp1-harec-0.26.0/bin/harec for ev (/build/source/ev) exited with status 4
make: *** [Makefile:16: check] Error 255</pre>

hareThirdParty.hare-json
<pre>53 |		append(bucket, (strings::dup(key), val));
   |	        ^

encoding/json/value.ha:130:23: error: Return type (str | nomem) is not assignable to function result type encoding::json::value

130 |			return strings::dup(s);
    |	                      ^

encoding/json/value.ha:132:20: error: Initializer of type (nomem | []encoding::json::value) is not assignable to binding type []encoding::json::value

132 |			let new: []value = alloc([], len(v));
    |	                   ^

encoding/json/value.ha:134:25: error: Cannot ignore error here

134 |				append(new, dup(v[i]));
    |	                        ^

/nix/store/qihhz65dp11y2yvcp9aka1v6kgwl4fp1-harec-0.26.0/bin/harec for encoding::json (/build/source/encoding/json) exited with status 4
make: *** [Makefile:17: check] Error 255</pre>

hareThirdParty.hare-ssh
<pre>@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;unpackPhase&quot; }
unpacking source archive /nix/store/akfxp00hqxg679p4n8413801x2njppjp-source
source root is source
Running phase: patchPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;patchPhase&quot; }
Running phase: updateAutotoolsGnuConfigScriptsPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;updateAutotoolsGnuConfigScriptsPhase&quot; }
Running phase: configurePhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;configurePhase&quot; }
no configure script, doing nothing
Running phase: buildPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;buildPhase&quot; }
build flags: SHELL=/nix/store/2hjsch59amjs3nbgh7ahcfzm2bfwl8zi-bash-5.3p9/bin/bash PREFIX=/nix/store/jqbs1zs29r2h5rhychxl38cgn0n35wil-hare-ssh-0-unstable-2023-11-16
make: Nothing to be done for &#x27;all&#x27;.
Running phase: checkPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;checkPhase&quot; }
check flags: SHELL=/nix/store/2hjsch59amjs3nbgh7ahcfzm2bfwl8zi-bash-5.3p9/bin/bash PREFIX=/nix/store/jqbs1zs29r2h5rhychxl38cgn0n35wil-hare-ssh-0-unstable-2023-11-16 VERBOSE=y check
hare test
Error: Dependency missing: crypto::bcrypt
make: *** [Makefile:15: check] Error 255</pre>

hareThirdParty.hare-toml
<pre>304 |				return root;
    |	                              ^

toml/parse/parse.ha:435:33: error: Cannot ignore error here

435 |					append(hierarchy, subparent);
    |	                                ^

toml/parse/parse.ha:460:68: error: Argument type (nomem | *toml::table) is not assignable to parameter type toml::container

460 |				let parsed = parse_key(&amp;ll, lt.pos, t, root,
    |	                                                                   ^

toml/parse/parse.ha:503:68: error: Argument type (nomem | *toml::table) is not assignable to parameter type toml::container

503 |				let parsed = parse_key(&amp;ll, lt.pos, t, root,
    |	                                                                   ^

/nix/store/qihhz65dp11y2yvcp9aka1v6kgwl4fp1-harec-0.26.0/bin/harec for toml::parse (/build/source/toml/parse) exited with status 4
make: *** [Makefile:22: check_local] Error 255</pre>

haredo
<pre>
354 |		return (proc, tmpfilepath);
    |	                    ^

src/haredo.ha:399:64: error: Argument type (nomem | []str) is not assignable to parameter type []str

399 |		case let s: str =&gt; yield strings::dupall(strings::split(s, &quot;.&quot;));
    |	                                                               ^

src/haredo.ha:425:39: error: Initializer of type (str | nomem) not assignable to struct field of type str

425 |			execdir = strings::dup(path::parent(dobuf)?),
    |	                                      ^

src/haredo.ha:441:29: error: No field by this name exists for this type

441 |		stream = 0: uintptr: *io::vtable,
    |	                            ^

/nix/store/qihhz65dp11y2yvcp9aka1v6kgwl4fp1-harec-0.26.0/bin/harec for /build/source/src exited with status 4</pre>

himitsu
<pre>HAREPATH: /nix/store/33hfgcp8jj92gzia5vi73b4hb4b39p60-hare-0.26.0/src/hare/stdlib
hare: /nix/store/7naq2nlazkwz7annrr3bg3gnq738wrfz-hare-wrapper/bin/hare
hare-native: /nix/store/7naq2nlazkwz7annrr3bg3gnq738wrfz-hare-wrapper/bin/hare-native
Running phase: unpackPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;unpackPhase&quot; }
unpacking source archive /nix/store/xz9f9qirwlz8pfm0dl3qcprfc5s2h6zf-source
source root is source
Running phase: patchPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;patchPhase&quot; }
Running phase: updateAutotoolsGnuConfigScriptsPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;updateAutotoolsGnuConfigScriptsPhase&quot; }
Running phase: configurePhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;configurePhase&quot; }
no configure script, doing nothing
Running phase: buildPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;buildPhase&quot; }
build flags: SHELL=/nix/store/2hjsch59amjs3nbgh7ahcfzm2bfwl8zi-bash-5.3p9/bin/bash
hare build  -o himitsud cmd/himitsud/
Error: /build/source/crypto/argon2bug/argon2.ha:10:14: syntax error: Unexpected &#x27;nomem&#x27;, was expecting &#x27;name&#x27;
make: *** [Makefile:24: himitsud] Error 255</pre>

---
### `aarch64-linux`

  :x: 12 packages failed to build:

- bonsai
- hareThirdParty.hare-compress
- hareThirdParty.hare-ev
- hareThirdParty.hare-json
- hareThirdParty.hare-png
- hareThirdParty.hare-ssh
- hareThirdParty.hare-toml
- haredo
- haredo.man
- himitsu
- treecat
- treecat.man

  :white_check_mark: 6 packages built:

- hare
- hare.man
- hareHook
- harec
- haredoc
- haredoc.man

---

Error logs: `aarch64-linux`

hareThirdParty.hare-compress
<pre>118 |		append(d.bufstart, b...);
    |	        ^

compress/flate/inflate.ha:124:9: error: Cannot ignore error here

124 |		append(d.hist, b[..n]...);
    |	        ^

compress/flate/inflate.ha:303:25: error: Cannot ignore error here

303 |				append(lens, c);
    |	                        ^

compress/flate/inflate.ha:322:25: error: Cannot ignore error here

322 |				append(lens, n);
    |	                        ^

/nix/store/z4sj1p1mncfsgh3hd8rhyaw0sq9jc045-harec-0.26.0/bin/harec for compress::flate (/build/source/compress/flate) exited with status 4
make: *** [Makefile:17: check] Error 255</pre>

hareThirdParty.hare-ev
<pre>83 |		append(loop.dispatch, dispatch);
   |	                                      ^

ev/+linux/loop.ha:84:42: error: Argument type (nomem | *ev::ondispatch) is not assignable to parameter type nullable *opaque

84 |		return mkreq(&amp;do_cancel, dispatch);
   |	                                         ^

ev/+linux/loop.ha:158:19: error: Cannot ignore error here

158 |		sort::sort(loop.events[..nevent], size(rt::epoll_event), &amp;sort_events);
    |	                  ^

ev/+linux/signal.ha:39:32: error: Cannot ignore error here

39 |				static append(signals, sig);
   |	                               ^

/nix/store/z4sj1p1mncfsgh3hd8rhyaw0sq9jc045-harec-0.26.0/bin/harec for ev (/build/source/ev) exited with status 4
make: *** [Makefile:16: check] Error 255</pre>

hareThirdParty.hare-json
<pre>53 |		append(bucket, (strings::dup(key), val));
   |	        ^

encoding/json/value.ha:130:23: error: Return type (str | nomem) is not assignable to function result type encoding::json::value

130 |			return strings::dup(s);
    |	                      ^

encoding/json/value.ha:132:20: error: Initializer of type (nomem | []encoding::json::value) is not assignable to binding type []encoding::json::value

132 |			let new: []value = alloc([], len(v));
    |	                   ^

encoding/json/value.ha:134:25: error: Cannot ignore error here

134 |				append(new, dup(v[i]));
    |	                        ^

/nix/store/z4sj1p1mncfsgh3hd8rhyaw0sq9jc045-harec-0.26.0/bin/harec for encoding::json (/build/source/encoding/json) exited with status 4
make: *** [Makefile:17: check] Error 255</pre>

hareThirdParty.hare-ssh
<pre>@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;unpackPhase&quot; }
unpacking source archive /nix/store/akfxp00hqxg679p4n8413801x2njppjp-source
source root is source
Running phase: patchPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;patchPhase&quot; }
Running phase: updateAutotoolsGnuConfigScriptsPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;updateAutotoolsGnuConfigScriptsPhase&quot; }
Running phase: configurePhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;configurePhase&quot; }
no configure script, doing nothing
Running phase: buildPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;buildPhase&quot; }
build flags: SHELL=/nix/store/kysqfpylfpl8yrmgahj1sk6yrih918gl-bash-5.3p9/bin/bash PREFIX=/nix/store/0l7pxhszxbg1m220s944z12rmm0k1cw8-hare-ssh-0-unstable-2023-11-16
make: Nothing to be done for &#x27;all&#x27;.
Running phase: checkPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;checkPhase&quot; }
check flags: SHELL=/nix/store/kysqfpylfpl8yrmgahj1sk6yrih918gl-bash-5.3p9/bin/bash PREFIX=/nix/store/0l7pxhszxbg1m220s944z12rmm0k1cw8-hare-ssh-0-unstable-2023-11-16 VERBOSE=y check
hare test
Error: Dependency missing: crypto::bcrypt
make: *** [Makefile:15: check] Error 255</pre>

hareThirdParty.hare-toml
<pre>304 |				return root;
    |	                              ^

toml/parse/parse.ha:435:33: error: Cannot ignore error here

435 |					append(hierarchy, subparent);
    |	                                ^

toml/parse/parse.ha:460:68: error: Argument type (nomem | *toml::table) is not assignable to parameter type toml::container

460 |				let parsed = parse_key(&amp;ll, lt.pos, t, root,
    |	                                                                   ^

toml/parse/parse.ha:503:68: error: Argument type (nomem | *toml::table) is not assignable to parameter type toml::container

503 |				let parsed = parse_key(&amp;ll, lt.pos, t, root,
    |	                                                                   ^

/nix/store/z4sj1p1mncfsgh3hd8rhyaw0sq9jc045-harec-0.26.0/bin/harec for toml::parse (/build/source/toml/parse) exited with status 4
make: *** [Makefile:22: check_local] Error 255</pre>

haredo
<pre>
354 |		return (proc, tmpfilepath);
    |	                    ^

src/haredo.ha:399:64: error: Argument type (nomem | []str) is not assignable to parameter type []str

399 |		case let s: str =&gt; yield strings::dupall(strings::split(s, &quot;.&quot;));
    |	                                                               ^

src/haredo.ha:425:39: error: Initializer of type (str | nomem) not assignable to struct field of type str

425 |			execdir = strings::dup(path::parent(dobuf)?),
    |	                                      ^

src/haredo.ha:441:29: error: No field by this name exists for this type

441 |		stream = 0: uintptr: *io::vtable,
    |	                            ^

/nix/store/z4sj1p1mncfsgh3hd8rhyaw0sq9jc045-harec-0.26.0/bin/harec for /build/source/src exited with status 4</pre>

himitsu
<pre>HAREPATH: /nix/store/x8hkqc2rmxqqlqcw3yfx9qh50rrw3qgv-hare-0.26.0/src/hare/stdlib
hare: /nix/store/wjx66n9c4nh4gs39sd8h0478k11pc5aq-hare-wrapper/bin/hare
hare-native: /nix/store/wjx66n9c4nh4gs39sd8h0478k11pc5aq-hare-wrapper/bin/hare-native
Running phase: unpackPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;unpackPhase&quot; }
unpacking source archive /nix/store/xz9f9qirwlz8pfm0dl3qcprfc5s2h6zf-source
source root is source
Running phase: patchPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;patchPhase&quot; }
Running phase: updateAutotoolsGnuConfigScriptsPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;updateAutotoolsGnuConfigScriptsPhase&quot; }
Running phase: configurePhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;configurePhase&quot; }
no configure script, doing nothing
Running phase: buildPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;buildPhase&quot; }
build flags: SHELL=/nix/store/kysqfpylfpl8yrmgahj1sk6yrih918gl-bash-5.3p9/bin/bash
hare build  -o himitsud cmd/himitsud/
Error: /build/source/crypto/argon2bug/argon2.ha:10:14: syntax error: Unexpected &#x27;nomem&#x27;, was expecting &#x27;name&#x27;
make: *** [Makefile:24: himitsud] Error 255</pre>

---
### `x86_64-darwin`
:white_check_mark: *No rebuilds*

---
### `aarch64-darwin`
:white_check_mark: *No rebuilds*
