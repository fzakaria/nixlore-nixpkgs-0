From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gnumeric: fix build for unkown bool error
Date: Wed, 18 Mar 2026 08:03:36 +0000
Message-ID: <500614.c4080479088@nixpkgs.nixlore.dev>
In-Reply-To: <500614@nixpkgs.nixlore.dev>
References: <500614@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/500614#issuecomment-4080479088
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Apparently the build is a bit flaky; on x86_64-linux I once got:
```
# [WRAP] Called as /build/source/tools/itstoolwrapper itstool -m ../es/es.mo ..//C/gnumeric.xml
# [WRAP] Running in /build/source/doc/es
# [WRAP] Running xmllint --noent -o ../es/../gnumeric-tmp.xml ..//C/gnumeric.xml
# [WRAP] Running itstool -m ../sv/sv.mo ../sv/../gnumeric-tmp.xml
Error: Could not parse document:
 ../de/../gnumeric-tmp.xml:7560:  parser  error :  AttValue: ' expected
               <imagedata fileref="figures
                                          ^
 ../de/../gnumeric-tmp.xml:7560:  parser  error :  attributes construct error
               <imagedata fileref="figures
                                          ^
 ../de/../gnumeric-tmp.xml:7560:  parser  error :  Couldn't find end of Start Tag imagedata line 7560
               <imagedata fileref="figures
                                          ^

# [WRAP] Failed, exit 256
make[2]: *** [Makefile:1416: de/de.stamp] Error 1
make[2]: *** Waiting for unfinished jobs....
# [WRAP] Running itstool -m ../es/es.mo ../es/../gnumeric-tmp.xml
# [WRAP] Running mv gnumeric-tmp.xml gnumeric.xml
# [WRAP] Running mv gnumeric-tmp.xml gnumeric.xml
make[2]: Leaving directory '/build/source/doc'
make[1]: *** [Makefile:667: all-recursive] Error 1
make[1]: Leaving directory '/build/source'
make: *** [Makefile:526: all] Error 2
```
but that's surely independent of the fix in this PR at least.
