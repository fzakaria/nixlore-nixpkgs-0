From: "cedric-lamalle" <cedric-lamalle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: ruby3.3-mathematical
Date: Sun, 12 Oct 2025 22:23:38 +0000
Message-ID: <451485@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/451485
X-GitHub-Login: cedric-lamalle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.11)

### Steps to reproduce

Try to build a package that depends on ruby3.3-mathematical, like asciidoctor. It will fail.

### Can Hydra reproduce this build failure?

Hydra doesn’t try to build the package.

### Link to Hydra build job

_No response_

### Relevant log output
```console
Local build output:

error: builder for '/nix/store/bnz6bgpg5d6y93ax1lsaixixvfbkabms-ruby3.3-mathematical-1.6.20.drv' failed with exit code 1;
       last 25 log lines:
       >      --without-pangocairo-1.0-dir
       >    --with-pangocairo-1.0-include=${pangocairo-1.0-dir}/include
       >     --without-pangocairo-1.0-include
       >        --with-pangocairo-1.0-lib=${pangocairo-1.0-dir}/lib
       >     --without-pangocairo-1.0-lib
       >    --with-pangocairo-1.0lib
       >        --without-pangocairo-1.0lib
       >     --use-system-mtex2MML
       > /nix/store/ag96fk1741pphp90cby09w9wgj0yyrm3-ruby-3.3.9/lib/ruby/3.3.0/fileutils.rb:1042:in `realpath': No such file or directory @ rb_check_realpath_internal - /nix/store/xd89gd98i3gmj6b11i1j9873arn1y9rn-ruby3.3-mathematical-1.6.20/lib/ruby/gems/3.3.0/gems/mathematical-1.6.20/ext/mathematical/mtex2MML/build/libmtex2MML.a (Errno::ENOENT)
       >        from /nix/store/ag96fk1741pphp90cby09w9wgj0yyrm3-ruby-3.3.9/lib/ruby/3.3.0/fileutils.rb:1042:in `copy_entry'
       >    from /nix/store/ag96fk1741pphp90cby09w9wgj0yyrm3-ruby-3.3.9/lib/ruby/3.3.0/fileutils.rb:990:in `block in cp_r'
       >  from /nix/store/ag96fk1741pphp90cby09w9wgj0yyrm3-ruby-3.3.9/lib/ruby/3.3.0/fileutils.rb:2469:in `block in fu_each_src_dest'
       >     from /nix/store/ag96fk1741pphp90cby09w9wgj0yyrm3-ruby-3.3.9/lib/ruby/3.3.0/fileutils.rb:2483:in `fu_each_src_dest0'
       >     from /nix/store/ag96fk1741pphp90cby09w9wgj0yyrm3-ruby-3.3.9/lib/ruby/3.3.0/fileutils.rb:2467:in `fu_each_src_dest'
       >      from /nix/store/ag96fk1741pphp90cby09w9wgj0yyrm3-ruby-3.3.9/lib/ruby/3.3.0/fileutils.rb:989:in `cp_r'
       >   from extconf.rb:84:in `<main>'
       >
       > To see why this extension failed to compile, please check the mkmf.log which can be found here:
       >
       >   /nix/store/xd89gd98i3gmj6b11i1j9873arn1y9rn-ruby3.3-mathematical-1.6.20/lib/ruby/gems/3.3.0/extensions/x86_64-linux/3.3.0/mathematical-1.6.20/mkmf.log
       >
       > extconf failed, exit code 1
       >
       > Gem files will remain installed in /nix/store/xd89gd98i3gmj6b11i1j9873arn1y9rn-ruby3.3-mathematical-1.6.20/lib/ruby/gems/3.3.0/gems/mathematical-1.6.20 for inspection.
```
PS: Hydra is broken:
```console
DBIx::Class::Storage::DBI::_dbh_execute(): DBI Exception: DBD::Pg::st execute failed: ERROR: canceling statement due to statement timeout [for Statement "SELECT me.id, me.finished, me.timestamp, me.jobset_id, me.job, me.nixname, me.description, me.drvpath, me.system, me.license, me.homepage, me.maintainers, me.maxsilent, me.timeout, me.ischannel, me.iscurrent, me.priority, me.globalpriority, me.starttime, me.stoptime, me.iscachedbuild, me.buildstatus, me.size, me.closuresize, me.releasename, me.keep, me.notificationpendingsince FROM builds me LEFT JOIN buildoutputs buildoutputs ON buildoutputs.build = me.id WHERE ( buildoutputs.path ILIKE ? ) ORDER BY id desc LIMIT ?" with ParamValues: 1='%ruby3.3-mathematical%', 2='10'] at /nix/store/869js2rgzz9l8szbmsj66ywqd99hbw1b-hydra-0.1.20250913.274027e/libexec/hydra/lib/Hydra/Controller/Root.pm line 545
```
### Additional context
Content of: `/nix/store/xd89gd98i3gmj6b11i1j9873arn1y9rn-ruby3.3-mathematical-1.6.20/lib/ruby/gems/3.3.0/extensions/x86_64-linux/3.3.0/mathematical-1.6.20/mkmf.log`:
```
find_executable: checking for cmake... -------------------- yes

--------------------

have_library: checking for -lxml2... -------------------- yes

LD_LIBRARY_PATH=.:/nix/store/ag96fk1741pphp90cby09w9wgj0yyrm3-ruby-3.3.9/lib "gcc -o conftest -I/nix/store/ag96fk1741pphp90cby09w9wgj0yyrm3-ruby-3.3.9/include/ruby-3.3.0/x86_64-linux -I/nix/store/ag96fk1741pphp90cby09w9wgj0yyrm3-ruby-3.3.9/include/ruby-3.3.0/ruby/backward -I/nix/store/ag96fk1741pphp90cby09w9wgj0yyrm3-ruby-3.3.9/include/ruby-3.3.0 -I.    -O3 -fPIC conftest.c  -L. -L/nix/store/ag96fk1741pphp90cby09w9wgj0yyrm3-ruby-3.3.9/lib -Wl,-rpath,/nix/store/ag96fk1741pphp90cby09w9wgj0yyrm3-ruby-3.3.9/lib -L. -fstack-protector-strong -rdynamic -Wl,-export-dynamic -Wl,--no-as-needed     -Wl,-rpath,/nix/store/ag96fk1741pphp90cby09w9wgj0yyrm3-ruby-3.3.9/lib -L/nix/store/ag96fk1741pphp90cby09w9wgj0yyrm3-ruby-3.3.9/lib -lruby-3.3.9  -lm -lpthread  -lc"
checked program was:
/* begin */
1: #include "ruby.h"
2:
3: int main(int argc, char **argv)
4: {
5:   return !!argv[argc];
6: }
/* end */

LD_LIBRARY_PATH=.:/nix/store/ag96fk1741pphp90cby09w9wgj0yyrm3-ruby-3.3.9/lib "gcc -o conftest -I/nix/store/ag96fk1741pphp90cby09w9wgj0yyrm3-ruby-3.3.9/include/ruby-3.3.0/x86_64-linux -I/nix/store/ag96fk1741pphp90cby09w9wgj0yyrm3-ruby-3.3.9/include/ruby-3.3.0/ruby/backward -I/nix/store/ag96fk1741pphp90cby09w9wgj0yyrm3-ruby-3.3.9/include/ruby-3.3.0 -I.    -O3 -fPIC conftest.c  -L. -L/nix/store/ag96fk1741pphp90cby09w9wgj0yyrm3-ruby-3.3.9/lib -Wl,-rpath,/nix/store/ag96fk1741pphp90cby09w9wgj0yyrm3-ruby-3.3.9/lib -L. -fstack-protector-strong -rdynamic -Wl,-export-dynamic -Wl,--no-as-needed     -Wl,-rpath,/nix/store/ag96fk1741pphp90cby09w9wgj0yyrm3-ruby-3.3.9/lib -L/nix/store/ag96fk1741pphp90cby09w9wgj0yyrm3-ruby-3.3.9/lib -lruby-3.3.9 -lxml2  -lm -lpthread  -lc"
checked program was:
/* begin */
 1: #include "ruby.h"
 2:
 3: /*top*/
 4: extern int t(void);
 5: int main(int argc, char **argv)
 6: {
 7:   if (argc > 1000000) {
 8:     int (* volatile tp)(void)=(int (*)(void))&t;
 9:     printf("%d", (*tp)());
10:   }
11:
12:   return !!argv[argc];
13: }
14:
15: int t(void) { ; return 0; }
/* end */

--------------------

have_library: checking for -lpangocairo-1.0... -------------------- yes

LD_LIBRARY_PATH=.:/nix/store/ag96fk1741pphp90cby09w9wgj0yyrm3-ruby-3.3.9/lib "gcc -o conftest -I/nix/store/ag96fk1741pphp90cby09w9wgj0yyrm3-ruby-3.3.9/include/ruby-3.3.0/x86_64-linux -I/nix/store/ag96fk1741pphp90cby09w9wgj0yyrm3-ruby-3.3.9/include/ruby-3.3.0/ruby/backward -I/nix/store/ag96fk1741pphp90cby09w9wgj0yyrm3-ruby-3.3.9/include/ruby-3.3.0 -I.    -O3 -fPIC conftest.c  -L. -L/nix/store/ag96fk1741pphp90cby09w9wgj0yyrm3-ruby-3.3.9/lib -Wl,-rpath,/nix/store/ag96fk1741pphp90cby09w9wgj0yyrm3-ruby-3.3.9/lib -L. -fstack-protector-strong -rdynamic -Wl,-export-dynamic -Wl,--no-as-needed    -lxml2  -Wl,-rpath,/nix/store/ag96fk1741pphp90cby09w9wgj0yyrm3-ruby-3.3.9/lib -L/nix/store/ag96fk1741pphp90cby09w9wgj0yyrm3-ruby-3.3.9/lib -lruby-3.3.9 -lpangocairo-1.0 -lxml2  -lm -lpthread  -lc"
checked program was:
/* begin */
 1: #include "ruby.h"
 2:
 3: /*top*/
 4: extern int t(void);
 5: int main(int argc, char **argv)
 6: {
 7:   if (argc > 1000000) {
 8:     int (* volatile tp)(void)=(int (*)(void))&t;
 9:     printf("%d", (*tp)());
10:   }
11:
12:   return !!argv[argc];
13: }
14:
15: int t(void) { ; return 0; }
/* end */

--------------------

find_header: checking for libxml/tree.h in /include/libxml2,/usr/include/libxml2,/usr/local/include/libxml2,/usr/include/libxml2... -------------------- no

LD_LIBRARY_PATH=.:/nix/store/ag96fk1741pphp90cby09w9wgj0yyrm3-ruby-3.3.9/lib "gcc -I/nix/store/ag96fk1741pphp90cby09w9wgj0yyrm3-ruby-3.3.9/include/ruby-3.3.0/x86_64-linux -I/nix/store/ag96fk1741pphp90cby09w9wgj0yyrm3-ruby-3.3.9/include/ruby-3.3.0/ruby/backward -I/nix/store/ag96fk1741pphp90cby09w9wgj0yyrm3-ruby-3.3.9/include/ruby-3.3.0 -I.    -O3 -fPIC   -c conftest.c"
conftest.c:3:10: fatal error: libxml/tree.h: No such file or directory
    3 | #include <libxml/tree.h>
      |          ^~~~~~~~~~~~~~~
compilation terminated.
checked program was:
/* begin */
1: #include "ruby.h"
2:
3: #include <libxml/tree.h>
/* end */

LD_LIBRARY_PATH=.:/nix/store/ag96fk1741pphp90cby09w9wgj0yyrm3-ruby-3.3.9/lib "gcc -I/nix/store/ag96fk1741pphp90cby09w9wgj0yyrm3-ruby-3.3.9/include/ruby-3.3.0/x86_64-linux -I/nix/store/ag96fk1741pphp90cby09w9wgj0yyrm3-ruby-3.3.9/include/ruby-3.3.0/ruby/backward -I/nix/store/ag96fk1741pphp90cby09w9wgj0yyrm3-ruby-3.3.9/include/ruby-3.3.0 -I.    -O3 -fPIC  -I/include/libxml2 -c conftest.c"
conftest.c:3:10: fatal error: libxml/tree.h: No such file or directory
    3 | #include <libxml/tree.h>
      |          ^~~~~~~~~~~~~~~
compilation terminated.
checked program was:
/* begin */
1: #include "ruby.h"
2:
3: #include <libxml/tree.h>
/* end */

LD_LIBRARY_PATH=.:/nix/store/ag96fk1741pphp90cby09w9wgj0yyrm3-ruby-3.3.9/lib "gcc -I/nix/store/ag96fk1741pphp90cby09w9wgj0yyrm3-ruby-3.3.9/include/ruby-3.3.0/x86_64-linux -I/nix/store/ag96fk1741pphp90cby09w9wgj0yyrm3-ruby-3.3.9/include/ruby-3.3.0/ruby/backward -I/nix/store/ag96fk1741pphp90cby09w9wgj0yyrm3-ruby-3.3.9/include/ruby-3.3.0 -I.    -O3 -fPIC  -I/usr/include/libxml2 -c conftest.c"
conftest.c:3:10: fatal error: libxml/tree.h: No such file or directory
    3 | #include <libxml/tree.h>
      |          ^~~~~~~~~~~~~~~
compilation terminated.
checked program was:
/* begin */
1: #include "ruby.h"
2:
3: #include <libxml/tree.h>
/* end */

LD_LIBRARY_PATH=.:/nix/store/ag96fk1741pphp90cby09w9wgj0yyrm3-ruby-3.3.9/lib "gcc -I/nix/store/ag96fk1741pphp90cby09w9wgj0yyrm3-ruby-3.3.9/include/ruby-3.3.0/x86_64-linux -I/nix/store/ag96fk1741pphp90cby09w9wgj0yyrm3-ruby-3.3.9/include/ruby-3.3.0/ruby/backward -I/nix/store/ag96fk1741pphp90cby09w9wgj0yyrm3-ruby-3.3.9/include/ruby-3.3.0 -I.    -O3 -fPIC  -I/usr/local/include/libxml2 -c conftest.c"
conftest.c:3:10: fatal error: libxml/tree.h: No such file or directory
    3 | #include <libxml/tree.h>
      |          ^~~~~~~~~~~~~~~
compilation terminated.
checked program was:
/* begin */
1: #include "ruby.h"
2:
3: #include <libxml/tree.h>
/* end */

LD_LIBRARY_PATH=.:/nix/store/ag96fk1741pphp90cby09w9wgj0yyrm3-ruby-3.3.9/lib "gcc -I/nix/store/ag96fk1741pphp90cby09w9wgj0yyrm3-ruby-3.3.9/include/ruby-3.3.0/x86_64-linux -I/nix/store/ag96fk1741pphp90cby09w9wgj0yyrm3-ruby-3.3.9/include/ruby-3.3.0/ruby/backward -I/nix/store/ag96fk1741pphp90cby09w9wgj0yyrm3-ruby-3.3.9/include/ruby-3.3.0 -I.    -O3 -fPIC  -I/usr/include/libxml2 -c conftest.c"
conftest.c:3:10: fatal error: libxml/tree.h: No such file or directory
    3 | #include <libxml/tree.h>
      |          ^~~~~~~~~~~~~~~
compilation terminated.
checked program was:
/* begin */
1: #include "ruby.h"
2:
3: #include <libxml/tree.h>
/* end */

--------------------

find_header: checking for libxml/parser.h in /include/libxml2,/usr/include/libxml2,/usr/local/include/libxml2,/usr/include/libxml2... -------------------- no

LD_LIBRARY_PATH=.:/nix/store/ag96fk1741pphp90cby09w9wgj0yyrm3-ruby-3.3.9/lib "gcc -I/nix/store/ag96fk1741pphp90cby09w9wgj0yyrm3-ruby-3.3.9/include/ruby-3.3.0/x86_64-linux -I/nix/store/ag96fk1741pphp90cby09w9wgj0yyrm3-ruby-3.3.9/include/ruby-3.3.0/ruby/backward -I/nix/store/ag96fk1741pphp90cby09w9wgj0yyrm3-ruby-3.3.9/include/ruby-3.3.0 -I.    -O3 -fPIC   -c conftest.c"
conftest.c:3:10: fatal error: libxml/parser.h: No such file or directory
    3 | #include <libxml/parser.h>
      |          ^~~~~~~~~~~~~~~~~
compilation terminated.
checked program was:
/* begin */
1: #include "ruby.h"
2:
3: #include <libxml/parser.h>
/* end */

LD_LIBRARY_PATH=.:/nix/store/ag96fk1741pphp90cby09w9wgj0yyrm3-ruby-3.3.9/lib "gcc -I/nix/store/ag96fk1741pphp90cby09w9wgj0yyrm3-ruby-3.3.9/include/ruby-3.3.0/x86_64-linux -I/nix/store/ag96fk1741pphp90cby09w9wgj0yyrm3-ruby-3.3.9/include/ruby-3.3.0/ruby/backward -I/nix/store/ag96fk1741pphp90cby09w9wgj0yyrm3-ruby-3.3.9/include/ruby-3.3.0 -I.    -O3 -fPIC  -I/include/libxml2 -c conftest.c"
conftest.c:3:10: fatal error: libxml/parser.h: No such file or directory
    3 | #include <libxml/parser.h>
      |          ^~~~~~~~~~~~~~~~~
compilation terminated.
checked program was:
/* begin */
1: #include "ruby.h"
2:
3: #include <libxml/parser.h>
/* end */

LD_LIBRARY_PATH=.:/nix/store/ag96fk1741pphp90cby09w9wgj0yyrm3-ruby-3.3.9/lib "gcc -I/nix/store/ag96fk1741pphp90cby09w9wgj0yyrm3-ruby-3.3.9/include/ruby-3.3.0/x86_64-linux -I/nix/store/ag96fk1741pphp90cby09w9wgj0yyrm3-ruby-3.3.9/include/ruby-3.3.0/ruby/backward -I/nix/store/ag96fk1741pphp90cby09w9wgj0yyrm3-ruby-3.3.9/include/ruby-3.3.0 -I.    -O3 -fPIC  -I/usr/include/libxml2 -c conftest.c"
conftest.c:3:10: fatal error: libxml/parser.h: No such file or directory
    3 | #include <libxml/parser.h>
      |          ^~~~~~~~~~~~~~~~~
compilation terminated.
checked program was:
/* begin */
1: #include "ruby.h"
2:
3: #include <libxml/parser.h>
/* end */

LD_LIBRARY_PATH=.:/nix/store/ag96fk1741pphp90cby09w9wgj0yyrm3-ruby-3.3.9/lib "gcc -I/nix/store/ag96fk1741pphp90cby09w9wgj0yyrm3-ruby-3.3.9/include/ruby-3.3.0/x86_64-linux -I/nix/store/ag96fk1741pphp90cby09w9wgj0yyrm3-ruby-3.3.9/include/ruby-3.3.0/ruby/backward -I/nix/store/ag96fk1741pphp90cby09w9wgj0yyrm3-ruby-3.3.9/include/ruby-3.3.0 -I.    -O3 -fPIC  -I/usr/local/include/libxml2 -c conftest.c"
conftest.c:3:10: fatal error: libxml/parser.h: No such file or directory
    3 | #include <libxml/parser.h>
      |          ^~~~~~~~~~~~~~~~~
compilation terminated.
checked program was:
/* begin */
1: #include "ruby.h"
2:
3: #include <libxml/parser.h>
/* end */

LD_LIBRARY_PATH=.:/nix/store/ag96fk1741pphp90cby09w9wgj0yyrm3-ruby-3.3.9/lib "gcc -I/nix/store/ag96fk1741pphp90cby09w9wgj0yyrm3-ruby-3.3.9/include/ruby-3.3.0/x86_64-linux -I/nix/store/ag96fk1741pphp90cby09w9wgj0yyrm3-ruby-3.3.9/include/ruby-3.3.0/ruby/backward -I/nix/store/ag96fk1741pphp90cby09w9wgj0yyrm3-ruby-3.3.9/include/ruby-3.3.0 -I.    -O3 -fPIC  -I/usr/include/libxml2 -c conftest.c"
conftest.c:3:10: fatal error: libxml/parser.h: No such file or directory
    3 | #include <libxml/parser.h>
      |          ^~~~~~~~~~~~~~~~~
compilation terminated.
checked program was:
/* begin */
1: #include "ruby.h"
2:
3: #include <libxml/parser.h>
/* end */

--------------------

find_header: checking for libxml/xpath.h in /include/libxml2,/usr/include/libxml2,/usr/local/include/libxml2,/usr/include/libxml2... -------------------- no

LD_LIBRARY_PATH=.:/nix/store/ag96fk1741pphp90cby09w9wgj0yyrm3-ruby-3.3.9/lib "gcc -I/nix/store/ag96fk1741pphp90cby09w9wgj0yyrm3-ruby-3.3.9/include/ruby-3.3.0/x86_64-linux -I/nix/store/ag96fk1741pphp90cby09w9wgj0yyrm3-ruby-3.3.9/include/ruby-3.3.0/ruby/backward -I/nix/store/ag96fk1741pphp90cby09w9wgj0yyrm3-ruby-3.3.9/include/ruby-3.3.0 -I.    -O3 -fPIC   -c conftest.c"
conftest.c:3:10: fatal error: libxml/xpath.h: No such file or directory
    3 | #include <libxml/xpath.h>
      |          ^~~~~~~~~~~~~~~~
compilation terminated.
checked program was:
/* begin */
1: #include "ruby.h"
2:
3: #include <libxml/xpath.h>
/* end */

LD_LIBRARY_PATH=.:/nix/store/ag96fk1741pphp90cby09w9wgj0yyrm3-ruby-3.3.9/lib "gcc -I/nix/store/ag96fk1741pphp90cby09w9wgj0yyrm3-ruby-3.3.9/include/ruby-3.3.0/x86_64-linux -I/nix/store/ag96fk1741pphp90cby09w9wgj0yyrm3-ruby-3.3.9/include/ruby-3.3.0/ruby/backward -I/nix/store/ag96fk1741pphp90cby09w9wgj0yyrm3-ruby-3.3.9/include/ruby-3.3.0 -I.    -O3 -fPIC  -I/include/libxml2 -c conftest.c"
conftest.c:3:10: fatal error: libxml/xpath.h: No such file or directory
    3 | #include <libxml/xpath.h>
      |          ^~~~~~~~~~~~~~~~
compilation terminated.
checked program was:
/* begin */
1: #include "ruby.h"
2:
3: #include <libxml/xpath.h>
/* end */

LD_LIBRARY_PATH=.:/nix/store/ag96fk1741pphp90cby09w9wgj0yyrm3-ruby-3.3.9/lib "gcc -I/nix/store/ag96fk1741pphp90cby09w9wgj0yyrm3-ruby-3.3.9/include/ruby-3.3.0/x86_64-linux -I/nix/store/ag96fk1741pphp90cby09w9wgj0yyrm3-ruby-3.3.9/include/ruby-3.3.0/ruby/backward -I/nix/store/ag96fk1741pphp90cby09w9wgj0yyrm3-ruby-3.3.9/include/ruby-3.3.0 -I.    -O3 -fPIC  -I/usr/include/libxml2 -c conftest.c"
conftest.c:3:10: fatal error: libxml/xpath.h: No such file or directory
    3 | #include <libxml/xpath.h>
      |          ^~~~~~~~~~~~~~~~
compilation terminated.
checked program was:
/* begin */
1: #include "ruby.h"
2:
3: #include <libxml/xpath.h>
/* end */

LD_LIBRARY_PATH=.:/nix/store/ag96fk1741pphp90cby09w9wgj0yyrm3-ruby-3.3.9/lib "gcc -I/nix/store/ag96fk1741pphp90cby09w9wgj0yyrm3-ruby-3.3.9/include/ruby-3.3.0/x86_64-linux -I/nix/store/ag96fk1741pphp90cby09w9wgj0yyrm3-ruby-3.3.9/include/ruby-3.3.0/ruby/backward -I/nix/store/ag96fk1741pphp90cby09w9wgj0yyrm3-ruby-3.3.9/include/ruby-3.3.0 -I.    -O3 -fPIC  -I/usr/local/include/libxml2 -c conftest.c"
conftest.c:3:10: fatal error: libxml/xpath.h: No such file or directory
    3 | #include <libxml/xpath.h>
      |          ^~~~~~~~~~~~~~~~
compilation terminated.
checked program was:
/* begin */
1: #include "ruby.h"
2:
3: #include <libxml/xpath.h>
/* end */

LD_LIBRARY_PATH=.:/nix/store/ag96fk1741pphp90cby09w9wgj0yyrm3-ruby-3.3.9/lib "gcc -I/nix/store/ag96fk1741pphp90cby09w9wgj0yyrm3-ruby-3.3.9/include/ruby-3.3.0/x86_64-linux -I/nix/store/ag96fk1741pphp90cby09w9wgj0yyrm3-ruby-3.3.9/include/ruby-3.3.0/ruby/backward -I/nix/store/ag96fk1741pphp90cby09w9wgj0yyrm3-ruby-3.3.9/include/ruby-3.3.0 -I.    -O3 -fPIC  -I/usr/include/libxml2 -c conftest.c"
conftest.c:3:10: fatal error: libxml/xpath.h: No such file or directory
    3 | #include <libxml/xpath.h>
      |          ^~~~~~~~~~~~~~~~
compilation terminated.
checked program was:
/* begin */
1: #include "ruby.h"
2:
3: #include <libxml/xpath.h>
/* end */

--------------------

find_header: checking for libxml/xpathInternals.h in /include/libxml2,/usr/include/libxml2,/usr/local/include/libxml2,/usr/include/libxml2... -------------------- no

LD_LIBRARY_PATH=.:/nix/store/ag96fk1741pphp90cby09w9wgj0yyrm3-ruby-3.3.9/lib "gcc -I/nix/store/ag96fk1741pphp90cby09w9wgj0yyrm3-ruby-3.3.9/include/ruby-3.3.0/x86_64-linux -I/nix/store/ag96fk1741pphp90cby09w9wgj0yyrm3-ruby-3.3.9/include/ruby-3.3.0/ruby/backward -I/nix/store/ag96fk1741pphp90cby09w9wgj0yyrm3-ruby-3.3.9/include/ruby-3.3.0 -I.    -O3 -fPIC   -c conftest.c"
conftest.c:3:10: fatal error: libxml/xpathInternals.h: No such file or directory
    3 | #include <libxml/xpathInternals.h>
      |          ^~~~~~~~~~~~~~~~~~~~~~~~~
compilation terminated.
checked program was:
/* begin */
1: #include "ruby.h"
2:
3: #include <libxml/xpathInternals.h>
/* end */

LD_LIBRARY_PATH=.:/nix/store/ag96fk1741pphp90cby09w9wgj0yyrm3-ruby-3.3.9/lib "gcc -I/nix/store/ag96fk1741pphp90cby09w9wgj0yyrm3-ruby-3.3.9/include/ruby-3.3.0/x86_64-linux -I/nix/store/ag96fk1741pphp90cby09w9wgj0yyrm3-ruby-3.3.9/include/ruby-3.3.0/ruby/backward -I/nix/store/ag96fk1741pphp90cby09w9wgj0yyrm3-ruby-3.3.9/include/ruby-3.3.0 -I.    -O3 -fPIC  -I/include/libxml2 -c conftest.c"
conftest.c:3:10: fatal error: libxml/xpathInternals.h: No such file or directory
    3 | #include <libxml/xpathInternals.h>
      |          ^~~~~~~~~~~~~~~~~~~~~~~~~
compilation terminated.
checked program was:
/* begin */
1: #include "ruby.h"
2:
3: #include <libxml/xpathInternals.h>
/* end */

LD_LIBRARY_PATH=.:/nix/store/ag96fk1741pphp90cby09w9wgj0yyrm3-ruby-3.3.9/lib "gcc -I/nix/store/ag96fk1741pphp90cby09w9wgj0yyrm3-ruby-3.3.9/include/ruby-3.3.0/x86_64-linux -I/nix/store/ag96fk1741pphp90cby09w9wgj0yyrm3-ruby-3.3.9/include/ruby-3.3.0/ruby/backward -I/nix/store/ag96fk1741pphp90cby09w9wgj0yyrm3-ruby-3.3.9/include/ruby-3.3.0 -I.    -O3 -fPIC  -I/usr/include/libxml2 -c conftest.c"
conftest.c:3:10: fatal error: libxml/xpathInternals.h: No such file or directory
    3 | #include <libxml/xpathInternals.h>
      |          ^~~~~~~~~~~~~~~~~~~~~~~~~
compilation terminated.
checked program was:
/* begin */
1: #include "ruby.h"
2:
3: #include <libxml/xpathInternals.h>
/* end */

LD_LIBRARY_PATH=.:/nix/store/ag96fk1741pphp90cby09w9wgj0yyrm3-ruby-3.3.9/lib "gcc -I/nix/store/ag96fk1741pphp90cby09w9wgj0yyrm3-ruby-3.3.9/include/ruby-3.3.0/x86_64-linux -I/nix/store/ag96fk1741pphp90cby09w9wgj0yyrm3-ruby-3.3.9/include/ruby-3.3.0/ruby/backward -I/nix/store/ag96fk1741pphp90cby09w9wgj0yyrm3-ruby-3.3.9/include/ruby-3.3.0 -I.    -O3 -fPIC  -I/usr/local/include/libxml2 -c conftest.c"
conftest.c:3:10: fatal error: libxml/xpathInternals.h: No such file or directory
    3 | #include <libxml/xpathInternals.h>
      |          ^~~~~~~~~~~~~~~~~~~~~~~~~
compilation terminated.
checked program was:
/* begin */
1: #include "ruby.h"
2:
3: #include <libxml/xpathInternals.h>
/* end */

LD_LIBRARY_PATH=.:/nix/store/ag96fk1741pphp90cby09w9wgj0yyrm3-ruby-3.3.9/lib "gcc -I/nix/store/ag96fk1741pphp90cby09w9wgj0yyrm3-ruby-3.3.9/include/ruby-3.3.0/x86_64-linux -I/nix/store/ag96fk1741pphp90cby09w9wgj0yyrm3-ruby-3.3.9/include/ruby-3.3.0/ruby/backward -I/nix/store/ag96fk1741pphp90cby09w9wgj0yyrm3-ruby-3.3.9/include/ruby-3.3.0 -I.    -O3 -fPIC  -I/usr/include/libxml2 -c conftest.c"
conftest.c:3:10: fatal error: libxml/xpathInternals.h: No such file or directory
    3 | #include <libxml/xpathInternals.h>
      |          ^~~~~~~~~~~~~~~~~~~~~~~~~
compilation terminated.
checked program was:
/* begin */
1: #include "ruby.h"
2:
3: #include <libxml/xpathInternals.h>
/* end */

--------------------
```
### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.17.1-arch1-1, EndeavourOS, noversion, 2025.03.19`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.27.1`
 - channels(root): `"nixpkgs"`
 - nixpkgs: `/nix/store/j1sqfmwbwh1wgnjw1g5ihljqdihvp0fq-nixpkgs/nixpkgs`

### Notify maintainers

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)

### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aopen+is%3Aissue+label%3A%220.kind%3A+build+failure%22).
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/451485
