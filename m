From: "snue" <snue@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openjdk11{, -headless}: fix UB in markOop
Date: Wed, 17 Jun 2026 09:19:36 +0000
Message-ID: <532394.c4728066609@nixpkgs.nixlore.dev>
In-Reply-To: <532394@nixpkgs.nixlore.dev>
References: <532394@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/532394#issuecomment-4728066609
X-GitHub-Login: snue
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> ❌ 6 packages failed to build:
>
>    envoy

FOD hash mismatch -> see https://github.com/envoyproxy/envoy/issues/44826

>    mathematica
>    mathematica-cuda
>    mathematica-webdoc
>    mathematica-webdoc-cuda

Require files from the commercial Mathematica CDROM distribution

>    textidote

The test failure was a timeout:
```
    [junit] Tests run: 13, Failures: 0, Errors: 1, Skipped: 0, Time elapsed: 45.103 sec
    [junit] 
    [junit] Testcase: testEachLanguage[de](ca.uqac.lif.textidote.LanguageCodeTest):     Caused an ERROR
    [junit] test timed out after 15000 milliseconds
    [junit] org.junit.runners.model.TestTimedOutException: test timed out after 15000 milliseconds
    [junit]     at app//gnu.trove.THashMap.rehash(THashMap.java:351)
    [junit]     at app//gnu.trove.THash.compact(THash.java:173)
    [junit]     at app//gnu.trove.THash.trimToSize(THash.java:187)
    [junit]     at app//org.languagetool.tools.MostlySingularMultiMap.<init>(MostlySingularMultiMap.java:41)
    [junit]     at app//org.languagetool.synthesis.ManualSynthesizer.<init>(ManualSynthesizer.java:57)
    [junit]     at app//org.languagetool.synthesis.BaseSynthesizer.<init>(BaseSynthesizer.java:73)
    [junit]     at app//org.languagetool.synthesis.BaseSynthesizer.<init>(BaseSynthesizer.java:101)
    [junit]     at app//org.languagetool.synthesis.GermanSynthesizer.<init>(GermanSynthesizer.java:43)
    [junit]     at app//org.languagetool.rules.de.GermanRepeatedWordsRule.<clinit>(GermanRepeatedWordsRule.java:33)
    [junit]     at app//org.languagetool.language.German.getRelevantRules(German.java:131)
    [junit]     at app//org.languagetool.language.GermanyGerman.getRelevantRules(GermanyGerman.java:53)
    [junit]     at app//org.languagetool.JLanguageTool.getAllBuiltinRules(JLanguageTool.java:488)
    [junit]     at app//org.languagetool.JLanguageTool.<init>(JLanguageTool.java:320)
    [junit]     at app//org.languagetool.JLanguageTool.<init>(JLanguageTool.java:289)
    [junit]     at app//org.languagetool.MultiThreadedJLanguageTool.<init>(MultiThreadedJLanguageTool.java:94)
    [junit]     at app//org.languagetool.MultiThreadedJLanguageTool.<init>(MultiThreadedJLanguageTool.java:84)
    [junit]     at app//org.languagetool.MultiThreadedJLanguageTool.<init>(MultiThreadedJLanguageTool.java:67)
    [junit]     at app//org.languagetool.MultiThreadedJLanguageTool.<init>(MultiThreadedJLanguageTool.java:51)
    [junit]     at app//ca.uqac.lif.textidote.rules.CheckLanguage.<init>(CheckLanguage.java:90)
    [junit]     at app//ca.uqac.lif.textidote.Main.mainLoop(Main.java:624)
    [junit]     at app//ca.uqac.lif.textidote.Main.mainLoop(Main.java:128)
    [junit]     at app//ca.uqac.lif.textidote.LanguageCodeTest.testEachLanguage(Unknown Source)
    [junit]     at java.base@11.0.32/jdk.internal.reflect.NativeMethodAccessorImpl.invoke0(Native Method)
    [junit]     at java.base@11.0.32/jdk.internal.reflect.NativeMethodAccessorImpl.invoke(NativeMethodAccessorImpl.java:62)
    [junit]     at java.base@11.0.32/jdk.internal.reflect.DelegatingMethodAccessorImpl.invoke(DelegatingMethodAccessorImpl.java:43)
    [junit]     at java.base@11.0.32/java.util.concurrent.FutureTask.run(FutureTask.java:264)
    [junit]     at java.base@11.0.32/java.lang.Thread.run(Thread.java:829)
    [junit] 
    [junit] 
    [junit] Test ca.uqac.lif.textidote.LanguageCodeTest FAILED
```
This succeeded on retry (`nix-build nixpkgs/ -A textidote` in the `nixpkgs-review` shell).
