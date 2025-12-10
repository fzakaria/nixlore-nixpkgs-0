From: "derjohn" <derjohn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: jameica: Migration Issues with plugin "hibiscus" from 2.10 to 2.12
Date: Wed, 10 Dec 2025 12:41:31 +0000
Message-ID: <469580@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/469580
X-GitHub-Login: derjohn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.05)

### Describe the bug

I had migrate from Jameica 2.10 (nix stable) to Jameica 2.12.0 (nix unstable).  While jameica is starting correctly and working with plugin hibscus 2.10.25 and 2.10.27, the plugin is not running with anymore as soon as you upgrade the plugin to Version 2.12.x. You need the 2.12.x in Germany due to the fact we have VoP (Payee Adress Verifcation) and 2.12 is the first plugin version that supports it.
I spent some hours figuring out what's wrong with the DB migration of the plugin. Long story short: It works if you run the linux64 binary from teh upstream author.  I can't really tell what's the cuprit, but it looks a little like the db driver of h2 db or the path to the h2 file isn't found.

### Steps to reproduce

Have a runninf hibiscus 2.10.27 (with jameica 2.10.s) and uograde both to the current 2.12.x releases, using jameica from nixos unstable.

### Expected behaviour

It should find it's DB

### Screenshots

_No response_

### Relevant log output
```console
[Wed Dec 10 12:05:36 CET 2025][INFO][main][de.willuhn.jameica.hbci.HBCI.init] starting init process for hibiscus
[Wed Dec 10 12:05:36 CET 2025][INFO][main][de.willuhn.jameica.hbci.server.HBCIDBServiceImpl.<init>] loading database driver: de.willuhn.jameica.hbci.server.DBSupportH2Impl
[Wed Dec 10 12:05:36 CET 2025][INFO][main][de.willuhn.jameica.hbci.server.DBSupportH2Impl.<init>] switching dbservice to uppercase
[Wed Dec 10 12:05:36 CET 2025][WARN][main][de.willuhn.jameica.hbci.server.DBSupportH2Impl.<init>] unable to determine h2 version
[Wed Dec 10 12:05:36 CET 2025][INFO][main][de.willuhn.datasource.db.DBServiceImpl.start] starting db service
[Wed Dec 10 12:05:36 CET 2025][INFO][main][de.willuhn.jameica.hbci.server.HBCIDBServiceImpl.checkConsistency] determine current database version
[Wed Dec 10 12:05:36 CET 2025][INFO][main][de.willuhn.datasource.db.DBServiceImpl.createConnection] creating new connection
[Wed Dec 10 12:05:36 CET 2025][INFO][main][de.willuhn.jameica.hbci.server.DBSupportH2Impl.getJdbcUrl] database encryption: XTEA
[Wed Dec 10 12:05:36 CET 2025][INFO][main][de.willuhn.jameica.hbci.server.DBSupportH2Impl.getJdbcUrl] jdbc url: jdbc:h2:/home/aj/.jameica/hibiscus/h2db/hibiscus;CIPHER=XTEA
[Wed Dec 10 12:05:36 CET 2025][INFO][main][de.willuhn.util.Base64.<clinit>] using base64 encoder/decoder: JavaEncoder
[Wed Dec 10 12:05:37 CET 2025][INFO][main][de.willuhn.datasource.db.DBServiceImpl.getConnection] created new connection for <local>
[Wed Dec 10 12:05:37 CET 2025][ERROR][main][de.willuhn.datasource.db.DBServiceImpl.createList] unable to create list for object de.willuhn.jameica.hbci.rmi.Version
java.sql.SQLException: database table not found: VERSION
        at de.willuhn.datasource.db.AbstractDBObject.init(AbstractDBObject.java:179)
        at de.willuhn.datasource.db.DBServiceImpl.create(DBServiceImpl.java:377)
        at de.willuhn.datasource.db.DBServiceImpl.createList(DBServiceImpl.java:420)
        at de.willuhn.jameica.hbci.server.HBCIDBServiceImpl.createList(HBCIDBServiceImpl.java:288)
        at de.willuhn.jameica.hbci.server.VersionUtil.getVersion(VersionUtil.java:44)
        at de.willuhn.jameica.hbci.server.HBCIDBServiceImpl.checkConsistency(HBCIDBServiceImpl.java:141)
        at de.willuhn.jameica.hbci.HBCI$1.call(HBCI.java:122)
        at de.willuhn.jameica.hbci.HBCI.call(HBCI.java:371)
        at de.willuhn.jameica.hbci.HBCI.init(HBCI.java:118)
        at de.willuhn.jameica.plugin.PluginLoader.initPlugin(PluginLoader.java:394)
        at de.willuhn.jameica.plugin.PluginLoader.init(PluginLoader.java:239)
        at de.willuhn.jameica.services.PluginService.init(PluginService.java:39)
        at de.willuhn.boot.BootLoader.resolve(BootLoader.java:139)
        at de.willuhn.boot.BootLoader.resolve(BootLoader.java:119)
        at de.willuhn.boot.BootLoader.getBootable(BootLoader.java:70)
        at de.willuhn.jameica.system.Application.init(Application.java:103)
        at de.willuhn.jameica.system.Application.newInstance(Application.java:87)
        at de.willuhn.jameica.Main.main(Main.java:78)

[Wed Dec 10 12:05:37 CET 2025][WARN][main][de.willuhn.jameica.hbci.server.HBCIDBServiceImpl.checkConsistency] unable to determine database version - database probably empty, recreating
[Wed Dec 10 12:05:37 CET 2025][INFO][main][de.willuhn.util.I18N.<init>] loading resource bundle lang/hibiscus_messages for locale de_DE
```
### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.18.0, NixOS, 25.05 (Warbler), 25.05.813435.ff06bd3398fb`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.28.5`
 - channels(aj): `""`
 - channels(root): `"home-manager-25.05.tar.gz, nixos-25.05, nixos-hardware, nixos-unstable"`
 - nixpkgs: `/nix/store/sxsq3lnlq1mcl0rvl7r5rdk847x71wkp-nixos-25.05/nixos`

### Notify maintainers

@flokli
@r3dl3g

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)

### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aopen+is%3Aissue+label%3A%220.kind%3A+bug%22+-label%3A%226.topic%3A+darwin%22+-label%3A%226.topic%3A+nixos%22).
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/469580
