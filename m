From: "iedame" <iedame@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tora: fix build with cmake4, mark as broken
Date: Mon, 27 Oct 2025 21:07:42 +0000
Message-ID: <455510.c3453343788@nixpkgs.nixlore.dev>
In-Reply-To: <455510@nixpkgs.nixlore.dev>
References: <455510@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/455510#issuecomment-3453343788
X-GitHub-Login: iedame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@peterhoeg Thank you Peter! I tested your suggestion but it still failed, any ideas why? I just removed the `broken = true;` and added your suggested dtl `let in` at top in the usual place and the other part in postPatch.
```
/nix/store/sw2wg770fs685yiwbz051bn1bhnlrgfg-qtbase-5.15.17-dev/include/QtCore/qstring.h:951:23: note: declared here
  951 |     static const Null null;
      |                       ^~~~
/build/source/src/core/tocache.h:509:107: warning: 'QString::null' is deprecated: use QString() [-Wdeprecated-declarations]
  509 |         toCacheEntryFunction(const QString &owner, const QString &name, const QString &comment = QString::null);
      |                                                                                                           ^~~~
/nix/store/sw2wg770fs685yiwbz051bn1bhnlrgfg-qtbase-5.15.17-dev/include/QtCore/qstring.h:951:23: note: declared here
  951 |     static const Null null;
      |                       ^~~~
/build/source/src/core/tocache.h:509:107: warning: 'QString::null' is deprecated: use QString() [-Wdeprecated-declarations]
  509 |         toCacheEntryFunction(const QString &owner, const QString &name, const QString &comment = QString::null);
      |                                                                                                           ^~~~
/nix/store/sw2wg770fs685yiwbz051bn1bhnlrgfg-qtbase-5.15.17-dev/include/QtCore/qstring.h:951:23: note: declared here
  951 |     static const Null null;
      |                       ^~~~
/build/source/src/core/tocache.h:517:106: warning: 'QString::null' is deprecated: use QString() [-Wdeprecated-declarations]
  517 |         toCacheEntryPackage(const QString &owner, const QString &name, const QString &comment = QString::null);
      |                                                                                                          ^~~~
/nix/store/sw2wg770fs685yiwbz051bn1bhnlrgfg-qtbase-5.15.17-dev/include/QtCore/qstring.h:951:23: note: declared here
  951 |     static const Null null;
      |                       ^~~~
/build/source/src/core/tocache.h:517:106: warning: 'QString::null' is deprecated: use QString() [-Wdeprecated-declarations]
  517 |         toCacheEntryPackage(const QString &owner, const QString &name, const QString &comment = QString::null);
      |                                                                                                          ^~~~
/nix/store/sw2wg770fs685yiwbz051bn1bhnlrgfg-qtbase-5.15.17-dev/include/QtCore/qstring.h:951:23: note: declared here
  951 |     static const Null null;
      |                       ^~~~
/build/source/src/core/tocache.h:525:110: warning: 'QString::null' is deprecated: use QString() [-Wdeprecated-declarations]
  525 |         toCacheEntryPackageBody(const QString &owner, const QString &name, const QString &comment = QString::null);
      |                                                                                                              ^~~~
/nix/store/sw2wg770fs685yiwbz051bn1bhnlrgfg-qtbase-5.15.17-dev/include/QtCore/qstring.h:951:23: note: declared here
  951 |     static const Null null;
      |                       ^~~~
/build/source/src/core/tocache.h:525:110: warning: 'QString::null' is deprecated: use QString() [-Wdeprecated-declarations]
  525 |         toCacheEntryPackageBody(const QString &owner, const QString &name, const QString &comment = QString::null);
      |                                                                                                              ^~~~
/nix/store/sw2wg770fs685yiwbz051bn1bhnlrgfg-qtbase-5.15.17-dev/include/QtCore/qstring.h:951:23: note: declared here
  951 |     static const Null null;
      |                       ^~~~
/build/source/src/core/tocache.h:533:104: warning: 'QString::null' is deprecated: use QString() [-Wdeprecated-declarations]
  533 |         toCacheEntryIndex(const QString &owner, const QString &name, const QString &comment = QString::null);
      |                                                                                                        ^~~~
/nix/store/sw2wg770fs685yiwbz051bn1bhnlrgfg-qtbase-5.15.17-dev/include/QtCore/qstring.h:951:23: note: declared here
  951 |     static const Null null;
      |                       ^~~~
/build/source/src/core/tocache.h:533:104: warning: 'QString::null' is deprecated: use QString() [-Wdeprecated-declarations]
  533 |         toCacheEntryIndex(const QString &owner, const QString &name, const QString &comment = QString::null);
      |                                                                                                        ^~~~
/nix/store/sw2wg770fs685yiwbz051bn1bhnlrgfg-qtbase-5.15.17-dev/include/QtCore/qstring.h:951:23: note: declared here
  951 |     static const Null null;
      |                       ^~~~
/build/source/src/core/tocache.h:541:107: warning: 'QString::null' is deprecated: use QString() [-Wdeprecated-declarations]
  541 |         toCacheEntrySequence(const QString &owner, const QString &name, const QString &comment = QString::null);
      |                                                                                                           ^~~~
/nix/store/sw2wg770fs685yiwbz051bn1bhnlrgfg-qtbase-5.15.17-dev/include/QtCore/qstring.h:951:23: note: declared here
  951 |     static const Null null;
      |                       ^~~~
/build/source/src/core/tocache.h:541:107: warning: 'QString::null' is deprecated: use QString() [-Wdeprecated-declarations]
  541 |         toCacheEntrySequence(const QString &owner, const QString &name, const QString &comment = QString::null);
      |                                                                                                           ^~~~
/nix/store/sw2wg770fs685yiwbz051bn1bhnlrgfg-qtbase-5.15.17-dev/include/QtCore/qstring.h:951:23: note: declared here
  951 |     static const Null null;
      |                       ^~~~
/build/source/src/core/tocache.h:549:106: warning: 'QString::null' is deprecated: use QString() [-Wdeprecated-declarations]
  549 |         toCacheEntryTrigger(const QString &owner, const QString &name, const QString &comment = QString::null);
      |                                                                                                          ^~~~
/nix/store/sw2wg770fs685yiwbz051bn1bhnlrgfg-qtbase-5.15.17-dev/include/QtCore/qstring.h:951:23: note: declared here
  951 |     static const Null null;
      |                       ^~~~
/build/source/src/core/tocache.h:549:106: warning: 'QString::null' is deprecated: use QString() [-Wdeprecated-declarations]
  549 |         toCacheEntryTrigger(const QString &owner, const QString &name, const QString &comment = QString::null);
      |                                                                                                          ^~~~
/nix/store/sw2wg770fs685yiwbz051bn1bhnlrgfg-qtbase-5.15.17-dev/include/QtCore/qstring.h:951:23: note: declared here
  951 |     static const Null null;
      |                       ^~~~
/build/source/src/core/tocache.h:557:85: warning: 'QString::null' is deprecated: use QString() [-Wdeprecated-declarations]
  557 |         toCacheEntryDatabase(const QString &name, const QString &comment = QString::null);
      |                                                                                     ^~~~
/nix/store/sw2wg770fs685yiwbz051bn1bhnlrgfg-qtbase-5.15.17-dev/include/QtCore/qstring.h:951:23: note: declared here
  951 |     static const Null null;
      |                       ^~~~
/build/source/src/core/tocache.h:557:85: warning: 'QString::null' is deprecated: use QString() [-Wdeprecated-declarations]
  557 |         toCacheEntryDatabase(const QString &name, const QString &comment = QString::null);
      |                                                                                     ^~~~
/nix/store/sw2wg770fs685yiwbz051bn1bhnlrgfg-qtbase-5.15.17-dev/include/QtCore/qstring.h:951:23: note: declared here
  951 |     static const Null null;
      |                       ^~~~
In file included from /build/source/src/editor/tosqltext.h:43:
/build/source/src/parsing/tsqlparse.h: In member function 'const QList<const SQLParser::Token*> SQLParser::Statement::declarations(const QString&) const':
/build/source/src/parsing/tsqlparse.h:725:45: warning: 'QList<T> QMap<K, V>::values(const Key&) const [with Key = QString; T = const SQLParser::Token*]' is deprecated: Use QMultiMap for maps storing multiple values with the same key. [-Wdeprecated-declarations]
  725 |                 return _mDeclarations.values(alias);
      |                        ~~~~~~~~~~~~~~~~~~~~~^~~~~~~
In file included from /nix/store/sw2wg770fs685yiwbz051bn1bhnlrgfg-qtbase-5.15.17-dev/include/QtCore/QMap:1,
                 from /nix/store/67fq91vwqglpm6pnv7h17amg7p0qqa1g-qscintilla-qt5-2.14.1/include/Qsci/qscilexer.h:26,
                 from /nix/store/67fq91vwqglpm6pnv7h17amg7p0qqa1g-qscintilla-qt5-2.14.1/include/Qsci/qscilexersql.h:27,
                 from /build/source/src/core/tosyntaxanalyzer.h:40:
/nix/store/sw2wg770fs685yiwbz051bn1bhnlrgfg-qtbase-5.15.17-dev/include/QtCore/qmap.h:1360:10: note: declared here
 1360 | QList<T> QMap<Key, T>::values(const Key &key) const
      |          ^~~~~~~~~~~~
make[1]: *** [CMakeFiles/Makefile2:279: src/CMakeFiles/tora.dir/all] Error 2
make: *** [Makefile:156: all] Error 2
error: Cannot build '/nix/store/98g0bga6an5maxblv2zi739nsy9bp70a-tora-3.2.176.drv'.
       Reason: builder failed with exit code 2.
       Output paths:
         /nix/store/df8ikq00nvvlvyi82mcw1c7jyxb0mshi-tora-3.2.176
       Last 25 log lines:
       >   557 |         toCacheEntryDatabase(const QString &name, const QString &comment = QString::null);
       >       |                                                                                     ^~~~
       > /nix/store/sw2wg770fs685yiwbz051bn1bhnlrgfg-qtbase-5.15.17-dev/include/QtCore/qstring.h:951:23: note: declared here
       >   951 |     static const Null null;
       >       |                       ^~~~
       > /build/source/src/core/tocache.h:557:85: warning: 'QString::null' is deprecated: use QString() [-Wdeprecated-declarations]
       >   557 |         toCacheEntryDatabase(const QString &name, const QString &comment = QString::null);
       >       |                                                                                     ^~~~
       > /nix/store/sw2wg770fs685yiwbz051bn1bhnlrgfg-qtbase-5.15.17-dev/include/QtCore/qstring.h:951:23: note: declared here
       >   951 |     static const Null null;
       >       |                       ^~~~
       > In file included from /build/source/src/editor/tosqltext.h:43:
       > /build/source/src/parsing/tsqlparse.h: In member function 'const QList<const SQLParser::Token*> SQLParser::Statement::declarations(const QString&) const':
       > /build/source/src/parsing/tsqlparse.h:725:45: warning: 'QList<T> QMap<K, V>::values(const Key&) const [with Key = QString; T = const SQLParser::Token*]' is deprecated: Use QMultiMap for maps storing multiple values with the same key. [-Wdeprecated-declarations]
       >   725 |                 return _mDeclarations.values(alias);
       >       |                        ~~~~~~~~~~~~~~~~~~~~~^~~~~~~
       > In file included from /nix/store/sw2wg770fs685yiwbz051bn1bhnlrgfg-qtbase-5.15.17-dev/include/QtCore/QMap:1,
       >                  from /nix/store/67fq91vwqglpm6pnv7h17amg7p0qqa1g-qscintilla-qt5-2.14.1/include/Qsci/qscilexer.h:26,
       >                  from /nix/store/67fq91vwqglpm6pnv7h17amg7p0qqa1g-qscintilla-qt5-2.14.1/include/Qsci/qscilexersql.h:27,
       >                  from /build/source/src/core/tosyntaxanalyzer.h:40:
       > /nix/store/sw2wg770fs685yiwbz051bn1bhnlrgfg-qtbase-5.15.17-dev/include/QtCore/qmap.h:1360:10: note: declared here
       >  1360 | QList<T> QMap<Key, T>::values(const Key &key) const
       >       |          ^~~~~~~~~~~~
       > make[1]: *** [CMakeFiles/Makefile2:279: src/CMakeFiles/tora.dir/all] Error 2
       > make: *** [Makefile:156: all] Error 2
       For full logs, run:
         nix log /nix/store/98g0bga6an5maxblv2zi739nsy9bp70a-tora-3.2.176.drv
➜  nixpkgs git:(cmake4/tora-) ✗
```
