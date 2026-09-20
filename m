From: "EpicEric" <EpicEric@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 000/100] treewide: fix link rot
Date: Sun, 20 Sep 2026 03:08:12 +0000
Message-ID: <565116@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/565116
X-GitHub-Login: EpicEric
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've run a basic scraper (httpx2 + BeautifulSoup4) and classifier (Jev 1.13) on top of nixpkgs to see if I could find instances of link rot (parked domains, malicious links, domain takeovers, etc.), and then reviewed each case flagged by my classifier by hand.

Wherever a new homepage for a project was located, I've replaced it. When no appropriate homepage was found, I've removed it.

---

Step 2 was to check if some of these links would eventually come back to life throughout the week (in case the servers went down during the weekend). This had been done between Sunday, September 19th and Friday, September 25th, at least once a day.

For verification, I've used a browser from my location (Brazil) and from a US proxy. The following candidate links have been evaluated:

Remaining links to healthcheck
```
http://apron.cri.ensmp.fr/library/
http://azsky2.html.xdomain.jp/soft/azpainter.html
http://b00merang.weebly.com/windows-10.html
http://bulletphysics.org
http://cegui.org.uk/
http://comicneue.com/
http://dag.wieers.com/home-made/unoconv/
http://delubrum.org/
http://dev.catalyst.perl.org
http://eclipsecolorthemes.org/
http://factorial.hu/plugins/lv2/ir
http://git.shadowcat.co.uk/gitweb/gitweb.cgi?p=p5sagit/strictures.git
http://guake-project.org
http://hg.hardcoded.net/hsaudiotag/
http://imager.perl.org
http://jim.tcl.tk/
http://jk.ozlabs.org/docs/sbkeysync-maintaing-uefi-key-databases
http://kmkeen.com/jshon
http://linukz.org/cd-discid.shtml
http://linvdr.org/projects/regionset/
http://mix-mplus-ipa.osdn.jp/migmix
http://mix-mplus-ipa.osdn.jp/migu/
http://monkey.org/~marius/nylon
http://moose.perl.org
http://ninka.turingmachine.org/
http://ohnopub.net/~ohnobinki/lcab
http://open-exodus.net/projects/Exporter-Declare
http://open-exodus.net/projects/Fennec-Lite
http://openkinect.org
http://perlcritic.com
http://pipelight.net/
http://plugin.org.uk
http://preaction.me/yancy/
http://projecthamster.org/
http://python-otr.pentabarf.de/
http://ratox.2f30.org/
http://redalertunplugged.com/
http://rogue.rogueforge.net/rogue-5-4/
http://sawfish.tuxfamily.org/
http://sawja.inria.fr/
http://shell-storm.org/project/ROPgadget/
http://sodabrew.com/libsieve/
http://support.identiv.com/products
http://tcpcrypt.org/
http://tech.motion-twin.com/xmllight.html
http://twiggy.wearpants.org
http://users.telenet.be/geertu/Linux/fbdev/
http://userspace.selinuxproject.org
http://web-cpan.berlios.de/modules/Test-Run
http://weizhongli-lab.org/cd-hit/
http://wiki.muiline.com/obex-data-server
http://wiki.sunqm.net/libcint
http://williambrent.conflations.com/pages/research.html
http://www.benno.id.au/code/pexif/
http://www.codenix.com/~tolua/
http://www.fixedsysexcelsior.com/
http://www.grinninglizard.com/tinyxml/index.html
http://www.hammersound.net/
http://www.liblogging.org/
http://www.libmng.com
http://www.lug.lk/fonts/lklug
http://www.myriabit.com/ljsyscall/
http://www.repoze.org/
http://www.sequelpro.com/
http://www.shumatech.com/web/products/bossa
http://www.t2-project.org/packages/bsd-games.html
http://www.thp.uni-duisburg.de/pstree/
http://www.tntnet.org/cxxtools.html
http://www.tntnet.org/tntdb.html
http://www.tntnet.org/tntnet.html
http://www.ugetdm.com
https://apfel.mi.infn.it/
https://bazaar.launchpad.net/~fourmond/pmount/main/files
https://blog.lxde.org/category/pcmanfm/
https://blog.neil.brown.name/category/wiggle/
https://bre.klaki.net/programs/colormake/
https://brygada1918.eu/
https://buttercup.pw
https://cctv-viewer.org
https://clayo.org/osmo/
https://code.agate.blue/agate/persisting-theory
https://code.soundsoftware.ac.uk/projects/qm-dsp
https://complogic.cs.mcgill.ca/beluga
https://cozy.geigi.de/
https://cryptopp.com/
https://cubicsdr.com
https://datree.io/
https://docs.adminerevo.org
https://dragnlabs.com/
https://e-imzo.soliq.uz
https://engineering.issuu.com/ocaml-zmq/
https://evans.syfm.me/
https://fig.io/manual/mailsy
https://fonts.jp/hanazono/
https://gcg.zib.de
https://geteventstore.com/
https://getfrog.app/
https://git-iit.fh-joanneum.at/oss/thesis-template
https://git.fem.gg/cafkafk/nix-weather
https://git.irde.st/we/irdest
https://git.kernel.dk/cgit/fio/
https://git.pengutronix.de/cgit/genimage
https://gitlab.hkust-gz.edu.cn/jlu625/typst-thesis-template
https://gowebly.org
https://gyp.gsrc.io
https://helper.readthedocs.org/
https://instead.syscall.ru/
https://ipam.lauka.net/
https://jxrlib.codeplex.com
https://ken.tossell.net/libuvc/
https://kiln.adnano.co/
https://kuzudb.com/
https://laurikari.net/tre/
https://ldap.perl.org
https://ldmud.eu
https://linuxonly.ru/page/modem-manager-gui
https://losslessaudiochecker.com
https://monai.io/deploy.html
https://monkey.org/~marius/pages/?page=trickle
https://mrsh.sh
https://musikcube.com/
https://neurobin.org/projects/softwares/unix/rnm/
https://neurobin.org/projects/softwares/unix/shc/
https://onboarding-oaas.docloud.ibmcloud.com/software/analytics/docloud/
https://onlinesupport.fujixerox.com
https://osdn.net/projects/efont/
https://people.via.ecp.fr/~remi/soft/gimp/gimp_plugin_en.php3#fourier
https://pgbigm.osdn.jp/
https://phpinsights.com/
https://piqi.org
https://plik.root.gg/
https://projects.sirrix.com/trac/tpmmanager
https://projects.universe-factory.net/projects/fastd/wiki
https://qtcustomplot.com/
https://reader.postlight.com
https://rinf.cunarist.com
https://schemamap.io
https://selendroid.io/
https://selinuxproject.org
https://spatial-shell.app
https://srush-minichain.hf.space
https://support.epson.net/linux/en/imagescanv3.php
https://swiftquit.com/
https://tangled.dzming.li/dzming.li/hust-cse-report
https://tjjr.fi/sw/python-uinput/
https://tmate.io/
https://ultralist.io
https://weber.itn.liu.se/~stegu/xteddy/
https://wiki.lxde.org/en/LXSession
https://www.christoph-sommer.de/loxodo/
https://www.ferretdb.com/
https://www.lonesock.net/soil.html
https://www.openonload.org
https://www.opensans.com
https://www.pachyderm.com/
https://www.pygame.org/
https://www.ravenbrook.com/project/mps
https://www.tedunangst.com/flak/post/signify
https://www.waffle-gl.org/
https://www.xfitter.org/xFitter
```
The other links were disqualified, as they were either a) confirmed to have been migrated to another location; b) originally typos; c) placeholders; d) duplicates; or e) taken over by a third-party.

The following sites were eventually reachable again in some way, and thus their changes were dropped from the PR:

- http://advsys.net/ken/utils.htm
- https://pdw.ex-parrot.com/iftop/
- http://www.lizard.ws/
- https://casys.gricad-pages.univ-grenoble-alpes.fr/givaro/
- https://freedv.org/
- https://gricad-gitlab.univ-grenoble-alpes.fr/verimag/synchrone/lutils
- https://gricad-gitlab.univ-grenoble-alpes.fr/verimag/synchrone/rdbg
- https://lwan.ws/
- https://readeck.org/
- https://www.oneshot.uno/
- https://www.rowetel.com/codec2.html
- http://www.rdfhdt.org/
- http://abcde.einval.com/wiki/
- http://www.opbyte.it/grsync/
- https://flexget.com/
- https://snappymail.eu
- https://softwarepublico.gov.br/social/pw3270/
- https://www.gecode.org/
- https://intelliscapesolutions.com/apps/caffeine

## Things done

- Built on platform:
  - [ ] x86_64-linux
  - [ ] aarch64-linux
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [ ] [NixOS tests] in [nixos/tests].
  - [ ] [Package tests] at `passthru.tests`.
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- [ ] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
- [ ] Tested basic functionality of all binary files, usually in `./result/bin/`.
- Nixpkgs Release Notes
  - [ ] Package update: when the change is major or breaking.
- NixOS Release Notes
  - [ ] Module addition: when adding a new NixOS module.
  - [ ] Module update: when the change is significant.
- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [x] Follows the [automation/AI policy].

[NixOS tests]: https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests
[Package tests]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#package-tests
[nixpkgs-review usage]: https://github.com/Mic92/nixpkgs-review#usage

[CONTRIBUTING.md]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md
[automation/AI policy]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy
[lib/tests]: https://github.com/NixOS/nixpkgs/blob/master/lib/tests
[maintainers/README.md]: https://github.com/NixOS/nixpkgs/blob/master/maintainers/README.md
[nixos/tests]: https://github.com/NixOS/nixpkgs/blob/master/nixos/tests
[pkgs/README.md]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md
[pkgs/test]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/test

---
GitHub: https://github.com/NixOS/nixpkgs/pull/565116
base-commit: d76b93ec10ebd4c1e959c983eefcc3281a8279ff
