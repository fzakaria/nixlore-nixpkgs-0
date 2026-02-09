From: "phanirithvij" <phanirithvij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] collabora-desktop: init at 25.04.9.2-2
Date: Mon, 09 Feb 2026 15:02:56 +0000
Message-ID: <485564.rc2783138671@nixpkgs.nixlore.dev>
In-Reply-To: <485564@nixpkgs.nixlore.dev>
References: <485564@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/485564#discussion_r2783138671
X-GitHub-Login: phanirithvij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/office/libreoffice/skip-broken-tests-collabora.patch b/pkgs/applications/office/libreoffice/skip-broken-tests-collabora.patch
> @@ -47,6 +60,35 @@ index 1396cef69fa5..8ca0e4043f72 100644
> [...]
> ++++ b/sc/qa/unit/subsequent_filters_test4.cxx
> +@@ -307,7 +307,8 @@ CPPUNIT_TEST_FIXTURE(ScFiltersTest4, testChartImportXLS)
> +     const SdrOle2Obj* pOleObj = getSingleChartObject(*pDoc, 0);
> +     CPPUNIT_ASSERT_MESSAGE("Failed to retrieve a chart object from the 2nd sheet.", pOleObj);
> + 
> +-    CPPUNIT_ASSERT_EQUAL(tools::Long(11137), pOleObj->GetLogicRect().getOpenWidth());
> ++    // This was 11137
> ++    CPPUNIT_ASSERT_EQUAL(tools::Long(9319), pOleObj->GetLogicRect().getOpenWidth());

I don't know why this size change is happening.
