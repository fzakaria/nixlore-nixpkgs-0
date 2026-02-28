From: "ju1m" <ju1m@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] collabora-desktop: init at 25.04.9.2-2
Date: Sat, 28 Feb 2026 21:23:40 +0000
Message-ID: <485564.c3977899035@nixpkgs.nixlore.dev>
In-Reply-To: <485564@nixpkgs.nixlore.dev>
References: <485564@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/485564#issuecomment-3977899035
X-GitHub-Login: ju1m
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I failed to reproduce this specific test failure (`CppunitTest_sd_export_tests-ooxml2`) with `nix develop -f. collabora-desktop.libreoffice`.

But first problem is that `pkgs/applications/office/libreoffice/default.nix`'s `preCheck` sets `export XDG_RUNTIME_DIR=$(mktemp -d)` which fails to work in `nix develop` when the tests call `systemd-run --scope --user` with:
```
Failed to connect to user scope bus via local transport: No such file or directory
```
That can be worked around with:
```console
$ make unitcheck slowcheck DBUS_SESSION_BUS_ADDRESS=unix:path=/run/user/$UID/bus XDG_RUNTIME_DIR=/run/user/$UID
Automatic fetching of external tarballs is disabled.
mkdir -p /tmp/zram1/core/instdir
/tmp/zram1/core/solenv/bin/install-gdb-printers -a /tmp/zram1/core/instdir -c
make -j 8  -rs -f /tmp/zram1/core/Makefile.gbuild   unitcheck slowcheck
[build CUT] chart2_common_functors
[build CUT] canvas_test
[build CUT] cppcanvas_test
[build CUT] dbaccess_dialog_save
[build CUT] dbaccess_empty_stdlib_save
[build CUT] dbaccess_nolib_save
[build CUT] dbaccess_hsql_schema_import
[build CUT] dbaccess_hsqldb_test
[build CUT] dbaccess_RowSetClones
[build CUT] dbaccess_CRMDatabase_test
[build CUT] basegfx
[build CUT] basic_scanner
[build CUT] basic_macros
[build CUT] binaryurp_test-cache
[build CUT] binaryurp_test-unmarshal
[build CUT] comphelper_parallelsort_test
[build CUT] comphelper_threadpool_test
[build CUT] comphelper_syntaxhighlight_test
[build CUT] comphelper_variadictemplates_test
[build CUT] comphelper_ifcontainer
[build CUT] comphelper_test
[build CUT] comphelper_weakbag
[build CUT] configmgr_unit
[build CUT] connectivity_commontools
[build CUT] connectivity_sharedresources
[build CUT] cppu_any-external
[build CUT] cppu_qa_any
[build CUT] cppu_qa_recursion
[build CUT] cppu_qa_reference
[build CUT] cppu_qa_unotype
[build CUT] cppu_test_cppumaker
[build CUT] cppu_typelib
[build CUT] cppuhelper_cppu_ifcontainer
[build CUT] cppuhelper_cppu_unourl
[build CUT] cppuhelper_qa_misc
[build CUT] cppuhelper_qa_weak
[build CUT] desktop_app
[build CUT] desktop_version
[build CUT] desktop_lib
[build CUT] desktop_lok_init
[build CUT] drawinglayer_processors
[build CUT] editeng_editeng
[build CUT] editeng_core
[build CUT] editeng_borderline
[build CUT] editeng_lookuptree
[build CUT] emfio_emf
[build CUT] emfio_wmf
[build CUT] extensions_bibliography
[build CUT] filter_xslt
[build CUT] filter_priority
[build CUT] filter_msfilter
[build CUT] filter_textfilterdetect
[build CUT] filter_pdf
[build CUT] filter_svg
[build CUT] hwpfilter_test_hwpfilter
[build CUT] i18nlangtag_test_languagetag
[build CUT] i18npool_break_iterator
[build CUT] i18npool_characterclassification
[build CUT] i18npool_ordinalsuffix
[build CUT] i18npool_textsearch
[build CUT] i18npool_calendar
[build CUT] i18npool_defaultnumberingprovider
[build CUT] i18npool_indexentry
[build CUT] i18npool_transliteration
[build CUT] i18nutil
[build CUT] jvmfwk_sunversion
[build CUT] libreofficekit_checkapi
[build CUT] lotuswordpro_test_lotuswordpro
[build CUT] lotuswordpro_import_test
[build CUT] o3tl_tests
[build CUT] officecfg_cppheader_test
[build CUT] oox_tokenmap
[build CUT] oox_vba_compression
[build CUT] oox_vba_encryption
[build CUT] oox_crypto
[build CUT] oox_mathml
[build CUT] oox_drawingml
[build CUT] oox_vml
[build CUT] oox_shape
[build CUT] oox_export
[build CUT] oox_mcgr
[build CUT] oox_testscene3d
[build CUT] oox_wpc_drawing_canvas
[build CUT] oox_helper
[build CUT] package2_test
[build ECH] CustomTarget/instsetoo_native/setup/setuprc
[build ECH] CustomTarget/instsetoo_native/setup/versionrc
[build PYT] pyuno_pytests_testssl
[build PYT] pyuno_pytests_testbz2
[build JUT] ridl_bridgefactory (skipped - no Junit)
[build JUT] ridl_connections (skipped - no Junit)
[build JUT] ridl_java (skipped - no Junit)
[build JUT] ridl_java_remote (skipped - no Junit)
[build JUT] ridl_remote (skipped - no Junit)
[build JUT] ridljar_typedesc (skipped - no Junit)
[build JUT] ridljar_uno (skipped - no Junit)
[build JUT] ridl_urp (skipped - no Junit)
[build JUT] ridljar_util (skipped - no Junit)
[build CUT] Module_DLL
[build CUT] sal_osl_security
[build CUT] sal_osl
[build CUT] sal_osl_file_details
[build CUT] sal_rtl
[build CUT] sal_types
[build CUT] salhelper_testapi
[build CUT] sax
[build CUT] sax_attributes
[build CUT] sax_parser
[build CUT] sax_xmlimport
[build CUT] sc_ucalc
[build CUT] sc_ucalc_nanpayload
[build CUT] sc_ucalc_condformat
[build CUT] sc_ucalc_copypaste
[build CUT] sc_ucalc_datatransformation
[build CUT] sc_ucalc_document_themes
[build CUT] sc_ucalc_formula
[build CUT] sc_ucalc_formula2
[build CUT] sc_ucalc_parallelism
[build CUT] sc_ucalc_pivottable
[build CUT] sc_ucalc_rangelst
[build CUT] sc_ucalc_range
[build CUT] sc_ucalc_sharedformula
[build CUT] sc_ucalc_sparkline
[build CUT] sc_ucalc_solver
[build CUT] sc_ucalc_sort
[build CUT] sc_filters_test
[build CUT] sc_mark_test
[build CUT] sc_core
[build CUT] sc_basic_types_test
[build CUT] sc_dataprovider
[build CUT] sc_cache_test
[build CUT] sc_parallelism
[build CUT] sc_shapetest
[build CUT] sc_inlinearray
[build CUT] sc_tiledrendering2
[build CUT] scaddins_analysis
[build CUT] sccomp_solver
[build CUT] sccomp_swarmsolvertest
[build CUT] sdext_pdfimport
[build CUT] sfx2_metadatable
[build CUT] sfx2_misc
[build CUT] sfx2_controlleritem
[build CUT] sfx2_classification
[build CUT] sfx2_view
[build CUT] sfx2_doc
[build CUT] slideshow
[build CUT] slideshow_engine
[build CUT] sot_test_sot
[build CUT] starmath_export
[build CUT] starmath_import
[build CUT] starmath_qa_cppunit
[build CUT] stoc_dump
[build CUT] stoc_uriproc
[build CUT] store
[build CUT] svgio
[build CUT] svgio_read
[build CUT] svgio_tools
[build CUT] svl_adrparse
[build CUT] svl_inetcontenttype
[build CUT] svl_items
[build CUT] svl_lngmisc
[build CUT] svl_lockfiles
[build CUT] svl_notify
[build CUT] svl_qa_cppunit
[build CUT] svl_urihelper
[build CUT] svtools_graphic
[build CUT] svtools_html
[build CUT] svx_unit
[build CUT] svx_gallery_test
[build CUT] svx_removewhichrange
[build CUT] svx_core
[build CUT] sw_uibase_unit
[build CUT] test_a11y
[build CUT] test_xpath
[build CUT] toolkit
[build CUT] toolkit_a11y
[build CUT] tools_test
[build CUT] tools_config
[build CUT] tools_unique_id
[build CUT] ucb_webdav_core
[build CUT] unotools_configpaths
[build CUT] unotools_fontdefs
[build CUT] unotools_fontcvt
[build CUT] vcl_drawmode
[build CUT] vcl_lifecycle
[build CUT] vcl_bitmap_test
[build CUT] vcl_bitmapprocessor_test
[build CUT] vcl_cjk
[build CUT] vcl_graphic_test
[build CUT] vcl_fontcharmap
[build CUT] vcl_font
[build CUT] vcl_fontfeature
[build CUT] vcl_fontmetric
[build CUT] vcl_text
[build CUT] vcl_textlayout
[build CUT] vcl_font_ttf_structure_test
[build CUT] vcl_filters_test
[build CUT] vcl_mnemonic
[build CUT] vcl_outdev
[build CUT] vcl_gradient
[build CUT] vcl_app_test
[build CUT] vcl_jpeg_read_write_test
[build CUT] vcl_svm_test
[build CUT] vcl_errorhandler
[build CUT] vcl_bitmap_render_test
[build CUT] vcl_apitests
[build CUT] vcl_png_test
[build CUT] vcl_widget_definition_reader_test
[build CUT] vcl_backend_test
[build CUT] vcl_blocklistparser_test
[build CUT] vcl_type_serializer_test
[build CUT] vcl_animation
[build CUT] vcl_pdfium_library_test
[build CUT] vcl_skia
[build CUT] vcl_filter_igif
[build CUT] vcl_timer
[build CUT] writerperfect_stream
[build CUT] writerperfect_wpftimport
[build CUT] xmloff_uxmloff
[build CUT] xmloff_style
[build CUT] xmloff_text
[build CUT] xmloff_draw
[build CUT] xmlscript_cppunit
[build CUT] chart2_export
[build CUT] chart2_export2
[build CUT] chart2_export3
[build CUT] chart2_import
[build CUT] chart2_import2
[build CUT] chart2_trendcalculators
[build CUT] chart2_dump
[build CUT] chart2_pivot_chart_test
[build CUT] chart2_geometry
[build CUT] chart2_uichart
[build CUT] chart2_xshape
[build CUT] cppcanvas_emfplus
[build CUT] drawinglayer_border
[build CUT] embeddedobj_general
[build CUT] framework_dispatch
[build CUT] framework_loadenv
[build CUT] framework_CheckXTitle
[build CUT] framework_services
[build CUT] sc_anchor_test
[build CUT] sc_cond_format_merge
[build CUT] sc_copypaste
[build CUT] sc_html_export_test
[build CUT] sc_goal_seek_test
[build CUT] sc_macros_test
[build CUT] sc_new_cond_format_api
[build CUT] sc_pdf_export
[build CUT] sc_pivottable_filters_test
[build CUT] sc_pivottable_formats_import_export_test
[build CUT] sc_scriptforge_test
[build CUT] sc_sparkline_test
[build CUT] sc_subsequent_filters_test
[build CUT] sc_subsequent_filters_test2
[build CUT] sc_subsequent_filters_test3
[build CUT] sc_subsequent_filters_test4
[build CUT] sc_subsequent_filters_test5
[build CUT] sc_subsequent_export_test
[build CUT] sc_subsequent_export_test2
[build CUT] sc_subsequent_export_test3
[build CUT] sc_subsequent_export_test4
Running as unit: -tmp-zram1-core-workdir-CppunitTest-sc_subsequent_filters_test3.test:20260228200341:3628849.scope; invocation ID: 5e317d45c10f4c62a5a2408a3423bd0e
[_RUN_____] testTdf108188_pagestyle::TestBody
testTdf108188_pagestyle::TestBody finished in: 654ms
[_RUN_____] testTdf82984_zip64XLSXImport::TestBody
testTdf82984_zip64XLSXImport::TestBody finished in: 94ms
[_RUN_____] testTdf104502_hiddenColsCountedInPageCount::TestBody
testTdf104502_hiddenColsCountedInPageCount::TestBody finished in: 60ms
[_RUN_____] testTdf130725::TestBody
testTdf130725::TestBody finished in: 57ms
[_RUN_____] testTdf129789::TestBody
testTdf129789::TestBody finished in: 95ms
[_RUN_____] testTdf128951::TestBody
testTdf128951::TestBody finished in: 44ms
[_RUN_____] testTdf141914::TestBody
testTdf141914::TestBody finished in: 178ms
[_RUN_____] testTdf31231::TestBody
testTdf31231::TestBody finished in: 97ms
[_RUN_____] testTdf104310::TestBody
testTdf104310::TestBody finished in: 160ms
[_RUN_____] testRhbz1390776::TestBody
testRhbz1390776::TestBody finished in: 59ms
[_RUN_____] testTdf103960::TestBody
testTdf103960::TestBody finished in: 61ms
[_RUN_____] testTdf88821_2::TestBody
testTdf88821_2::TestBody finished in: 49ms
[_RUN_____] testTdf88821::TestBody
testTdf88821::TestBody finished in: 52ms
[_RUN_____] testTdf98657::TestBody
testTdf98657::TestBody finished in: 116ms
[_RUN_____] testTdf91979::TestBody
testTdf91979::TestBody finished in: 63ms
[_RUN_____] testTdf43534::TestBody
testTdf43534::TestBody finished in: 104ms
[_RUN_____] testTdf43700::TestBody
testTdf43700::TestBody finished in: 72ms
[_RUN_____] testTdf36933::TestBody
testTdf36933::TestBody finished in: 87ms
[_RUN_____] testTdf64229::TestBody
testTdf64229::TestBody finished in: 94ms
[_RUN_____] testTdf137216_HideCol::TestBody
testTdf137216_HideCol::TestBody finished in: 73ms
[_RUN_____] testTdf151818_SmartArtFontColor::TestBody
testTdf151818_SmartArtFontColor::TestBody finished in: 104ms
[_RUN_____] testTdf83671_SmartArt_import2::TestBody
testTdf83671_SmartArt_import2::TestBody finished in: 124ms
[_RUN_____] testTdf83671_SmartArt_import::TestBody
testTdf83671_SmartArt_import::TestBody finished in: 125ms
[_RUN_____] testTooManyColsRows::TestBody
testTooManyColsRows::TestBody finished in: 331ms
[_RUN_____] testInvalidBareBiff5::TestBody
testInvalidBareBiff5::TestBody finished in: 63ms
[_RUN_____] testAutofilterNamedRangesXLSX::TestBody
testAutofilterNamedRangesXLSX::TestBody finished in: 80ms
[_RUN_____] testTdf139763ShapeAnchor::TestBody
testTdf139763ShapeAnchor::TestBody finished in: 81ms
[_RUN_____] testTdf147014::TestBody
testTdf147014::TestBody finished in: 97ms
[_RUN_____] testTdf146722::TestBody
testTdf146722::TestBody finished in: 68ms
[_RUN_____] testTdf144740::TestBody
testTdf144740::TestBody finished in: 87ms
[_RUN_____] testTdf139612::TestBody
testTdf139612::TestBody finished in: 99ms
[_RUN_____] testTdf119190::TestBody
testTdf119190::TestBody finished in: 101ms
[_RUN_____] testTdf129940::TestBody
testTdf129940::TestBody finished in: 109ms
[_RUN_____] testDeleteCirclesInRowAndCol::TestBody
testDeleteCirclesInRowAndCol::TestBody finished in: 70ms
[_RUN_____] testDrawCircleInMergeCells::TestBody
testDrawCircleInMergeCells::TestBody finished in: 85ms
[_RUN_____] testDeleteCircles::TestBody
testDeleteCircles::TestBody finished in: 89ms
[_RUN_____] testTextLengthDataValidityXLSX::TestBody
testTextLengthDataValidityXLSX::TestBody finished in: 76ms
[_RUN_____] testTextBoxBodyRotateAngle::TestBody
testTextBoxBodyRotateAngle::TestBody finished in: 81ms
[_RUN_____] testTextBoxBodyUpright::TestBody
testTextBoxBodyUpright::TestBody finished in: 92ms
[_RUN_____] testShapeDisplacementOnRotationImport::TestBody
testShapeDisplacementOnRotationImport::TestBody finished in: 97ms
[_RUN_____] testShapeRotationImport::TestBody
testShapeRotationImport::TestBody finished in: 124ms
[_RUN_____] testPreviewMissingObjLink::TestBody
testPreviewMissingObjLink::TestBody finished in: 83ms
[_RUN_____] testTdf152053::TestBody
testTdf152053::TestBody finished in: 63ms
[_RUN_____] testTdf148423::TestBody
testTdf148423::TestBody finished in: 62ms
[_RUN_____] testXLSDefColWidth::TestBody
/tmp/zram1/core/sc/qa/unit/subsequent_filters_test3.cxx:684:testXLSDefColWidth::TestBody
equality assertion failed
- Expected: 841
- Actual  : 1005

testXLSDefColWidth::TestBody finished in: 111ms
[_RUN_____] testAutoheight2Rows::TestBody
testAutoheight2Rows::TestBody finished in: 82ms
[_RUN_____] testVBAMacroFunctionODS::TestBody
=NRALBUMS(A1)
testVBAMacroFunctionODS::TestBody finished in: 138ms
[_RUN_____] testTdf115022::TestBody
testTdf115022::TestBody finished in: 103ms
[_RUN_____] testTdf98481::TestBody
testTdf98481::TestBody finished in: 106ms
[_RUN_____] testTdf35636::TestBody
testTdf35636::TestBody finished in: 82ms
[_RUN_____] testTdf72470::TestBody
testTdf72470::TestBody finished in: 79ms
[_RUN_____] testTdf112780::TestBody
testTdf112780::TestBody finished in: 189ms
[_RUN_____] testTdf137453::TestBody
testTdf137453::TestBody finished in: 90ms
[_RUN_____] testTdf62268::TestBody
testTdf62268::TestBody finished in: 133ms
[_RUN_____] testTdf70455::TestBody
testTdf70455::TestBody finished in: 147ms
[_RUN_____] testTdf141495::TestBody
Dialog "Information, Because the current formula separator settings conflict with the locale, the formula separators have been reset to their default values."cancelled in silent modetestTdf141495::TestBody finished in: 136ms
[_RUN_____] testTdf137091::TestBody
testTdf137091::TestBody finished in: 119ms
[_RUN_____] testTdf150815_RepaintSparkline::TestBody
Dialog "Information, Because the current formula separator settings conflict with the locale, the formula separators have been reset to their default values."cancelled in silent modetestTdf150815_RepaintSparkline::TestBody finished in: 116ms
[_RUN_____] testTdf131471::TestBody
testTdf131471::TestBody finished in: 160ms
[_RUN_____] testCondFormatFormulaListenerXLSX::TestBody
testCondFormatFormulaListenerXLSX::TestBody finished in: 187ms
[_RUN_____] testtdf120301_xmlSpaceParsingXLSX::TestBody
testtdf120301_xmlSpaceParsingXLSX::TestBody finished in: 195ms
[_RUN_____] testTdf60673::TestBody
testTdf60673::TestBody finished in: 135ms
[_RUN_____] testActiveXCheckboxXLSX::TestBody
testActiveXCheckboxXLSX::TestBody finished in: 338ms
[_RUN_____] testPageScalingXLSX::TestBody
testPageScalingXLSX::TestBody finished in: 176ms
[_RUN_____] testCondFormatXLSB::TestBody
testCondFormatXLSB::TestBody finished in: 165ms
[_RUN_____] testWrapAndShrinkXLSXML::TestBody
testWrapAndShrinkXLSXML::TestBody finished in: 107ms
[_RUN_____] testCharacterSetXLSXML::TestBody
testCharacterSetXLSXML::TestBody finished in: 110ms
[_RUN_____] testColumnWidthRowHeightXLSXML::TestBody
testColumnWidthRowHeightXLSXML::TestBody finished in: 99ms
[_RUN_____] testHiddenRowsColumnsXLSXML::TestBody
testHiddenRowsColumnsXLSXML::TestBody finished in: 96ms
[_RUN_____] testBorderColorsXLSXML::TestBody
testBorderColorsXLSXML::TestBody finished in: 96ms
subsequent_filters_test3.cxx:684:Assertion
Test name: testXLSDefColWidth::TestBody
equality assertion failed
- Expected: 841
- Actual  : 1005

Failures !!!
Run: 70   Failure total: 1   Failures: 1   Errors: 0
No coredumps found.

Error: a unit test failed, please do one of:

make CppunitTest_sc_subsequent_filters_test3 CPPUNITTRACE="gdb --args"
    # for interactive debugging on Linux
make CppunitTest_sc_subsequent_filters_test3 VALGRIND=memcheck
    # for memory checking
make CppunitTest_sc_subsequent_filters_test3 DEBUGCPPUNIT=TRUE
    # for exception catching

You can limit the execution to just one particular test by:

make CPPUNIT_TEST_NAME="testXYZ" ...above mentioned params...

make[1]: *** [/tmp/zram1/core/solenv/gbuild/CppunitTest.mk:130: /tmp/zram1/core/workdir/CppunitTest/sc_subsequent_filters_test3.test] Error 1
make[1]: *** Attente des tâches non terminées....
Running as unit: -tmp-zram1-core-workdir-CppunitTest-sc_subsequent_filters_test4.test:20260228200342:3629050.scope; invocation ID: 4dd83e4658094fe3b370eb38f9d23ab8
[_RUN_____] testCellTextRotation::TestBody
testCellTextRotation::TestBody finished in: 420ms
[_RUN_____] testRowImportCellStyleIssue::TestBody
testRowImportCellStyleIssue::TestBody finished in: 436ms
[_RUN_____] testTdf125580::TestBody
testTdf125580::TestBody finished in: 102ms
[_RUN_____] testTdf142905::TestBody
testTdf142905::TestBody finished in: 87ms
[_RUN_____] testTdf155402::TestBody
testTdf155402::TestBody finished in: 143ms
[_RUN_____] testForcepoint107::TestBody
testForcepoint107::TestBody finished in: 538ms
[_RUN_____] testSortWithFormattingXLS::TestBody
testSortWithFormattingXLS::TestBody finished in: 64ms
[_RUN_____] testSortWithSheetExternalReferencesODS::TestBody
testSortWithSheetExternalReferencesODS::TestBody finished in: 108ms
[_RUN_____] testSortWithSharedFormulasODS::TestBody
testSortWithSharedFormulasODS::TestBody finished in: 113ms
[_RUN_____] testEnhancedProtectionXLSX::TestBody
testEnhancedProtectionXLSX::TestBody finished in: 94ms
[_RUN_____] testEnhancedProtectionXLS::TestBody
testEnhancedProtectionXLS::TestBody finished in: 66ms
[_RUN_____] testCommentSize::TestBody
testCommentSize::TestBody finished in: 97ms
[_RUN_____] testTdf150599::TestBody
testTdf150599::TestBody finished in: 111ms
[_RUN_____] testTdf155046::TestBody
testTdf155046::TestBody finished in: 111ms
[_RUN_____] testSheetNamesXLSX::TestBody
testSheetNamesXLSX::TestBody finished in: 158ms
[_RUN_____] testTdf153924::TestBody
testTdf153924::TestBody finished in: 82ms
[_RUN_____] testSharedFormulaRefUpdateXLSX::TestBody
testSharedFormulaRefUpdateXLSX::TestBody finished in: 98ms
[_RUN_____] testSharedFormulaXLSX::TestBody
testSharedFormulaXLSX::TestBody finished in: 104ms
[_RUN_____] testSharedFormulaXLS::TestBody
testSharedFormulaXLS::TestBody finished in: 138ms
[_RUN_____] testTdf144758_DBDataDefaultOrientation::TestBody
testTdf144758_DBDataDefaultOrientation::TestBody finished in: 60ms
[_RUN_____] testEscapedUnicodeXLSX::TestBody
testEscapedUnicodeXLSX::TestBody finished in: 90ms
[_RUN_____] testTdf149484::TestBody
testTdf149484::TestBody finished in: 90ms
[_RUN_____] testTdf129681::TestBody
testTdf129681::TestBody finished in: 93ms
[_RUN_____] testImportCrashes::TestBody
testImportCrashes::TestBody finished in: 3081ms
[_RUN_____] testTdf147955::TestBody
testTdf147955::TestBody finished in: 96ms
[_RUN_____] testTdf151046::TestBody
testTdf151046::TestBody finished in: 84ms
[_RUN_____] testTdf151958::TestBody
testTdf151958::TestBody finished in: 155ms
[_RUN_____] testTdf153444::TestBody
testTdf153444::TestBody finished in: 75ms
[_RUN_____] testFormulaDependency::TestBody
testFormulaDependency::TestBody finished in: 91ms
[_RUN_____] testLiteralInFormulaXLS::TestBody
testLiteralInFormulaXLS::TestBody finished in: 80ms
[_RUN_____] testOrcusODSStyleInterface::TestBody
testOrcusODSStyleInterface::TestBody finished in: 2ms
[_RUN_____] testTdf153514::TestBody
testTdf153514::TestBody finished in: 1ms
[_RUN_____] testColorScaleNumWithRefXLSX::TestBody
testColorScaleNumWithRefXLSX::TestBody finished in: 114ms
[_RUN_____] testCondFormatParentXLSX::TestBody
testCondFormatParentXLSX::TestBody finished in: 116ms
[_RUN_____] testTdf64401::TestBody
testTdf64401::TestBody finished in: 99ms
[_RUN_____] testTdf101104::TestBody
testTdf101104::TestBody finished in: 178ms
[_RUN_____] testCondFormatThemeColor3XLSX::TestBody
testCondFormatThemeColor3XLSX::TestBody finished in: 114ms
[_RUN_____] testCondFormatThemeColor2XLSX::TestBody
testCondFormatThemeColor2XLSX::TestBody finished in: 106ms
[_RUN_____] testCondFormatThemeColorXLSX::TestBody
testCondFormatThemeColorXLSX::TestBody finished in: 121ms
[_RUN_____] testCondFormatImportCellIs::TestBody
testCondFormatImportCellIs::TestBody finished in: 125ms
[_RUN_____] testNewCondFormatXLSX::TestBody
testNewCondFormatXLSX::TestBody finished in: 120ms
[_RUN_____] testNewCondFormatODS::TestBody
testNewCondFormatODS::TestBody finished in: 100ms
[_RUN_____] testColorScaleXLSX::TestBody
testColorScaleXLSX::TestBody finished in: 159ms
[_RUN_____] testColorScaleODS::TestBody
testColorScaleODS::TestBody finished in: 130ms
[_RUN_____] testDataBarXLSX::TestBody
testDataBarXLSX::TestBody finished in: 130ms
[_RUN_____] testDataBarODS::TestBody
testDataBarODS::TestBody finished in: 108ms
[_RUN_____] testRichTextContentODS::TestBody
testRichTextContentODS::TestBody finished in: 112ms
[_RUN_____] testRowHeightTdf165003::TestBody
testRowHeightTdf165003::TestBody finished in: 106ms
[_RUN_____] testRowHeightODS::TestBody
testRowHeightODS::TestBody finished in: 93ms
[_RUN_____] testCellAnchoredHiddenShapesXLSX::TestBody
testCellAnchoredHiddenShapesXLSX::TestBody finished in: 169ms
[_RUN_____] testCellAnchoredShapesODS::TestBody
testCellAnchoredShapesODS::TestBody finished in: 107ms
[_RUN_____] testNumberFormatCSV::TestBody
testNumberFormatCSV::TestBody finished in: 91ms
[_RUN_____] testNumberFormatHTML::TestBody
testNumberFormatHTML::TestBody finished in: 93ms
[_RUN_____] testChartImportXLS::TestBody
/tmp/zram1/core/sc/qa/unit/subsequent_filters_test4.cxx:311:testChartImportXLS::TestBody
equality assertion failed
- Expected: 9319
- Actual  : 11137

testChartImportXLS::TestBody finished in: 191ms
[_RUN_____] testChartImportODS::TestBody
testChartImportODS::TestBody finished in: 176ms
[_RUN_____] testActiveXOptionButtonGroup::TestBody
testActiveXOptionButtonGroup::TestBody finished in: 140ms
[_RUN_____] testLegacyOptionButtonGroupBox::TestBody
testLegacyOptionButtonGroupBox::TestBody finished in: 130ms
[_RUN_____] testTdf162093::TestBody
testTdf162093::TestBody finished in: 130ms
[_RUN_____] testTdf76115::TestBody
testTdf76115::TestBody finished in: 201ms
[_RUN_____] testTdf131575::TestBody
testTdf131575::TestBody finished in: 236ms
[_RUN_____] testControlImport::TestBody
testControlImport::TestBody finished in: 156ms
[_RUN_____] testPasswordWrongSHA::TestBody
testPasswordWrongSHA::TestBody finished in: 153ms
[_RUN_____] testPasswordOld::TestBody
testPasswordOld::TestBody finished in: 115ms
[_RUN_____] testPasswordNew::TestBody
testPasswordNew::TestBody finished in: 126ms
subsequent_filters_test4.cxx:311:Assertion
Test name: testChartImportXLS::TestBody
equality assertion failed
- Expected: 9319
- Actual  : 11137

Failures !!!
Run: 64   Failure total: 1   Failures: 1   Errors: 0
No coredumps found.

Error: a unit test failed, please do one of:

make CppunitTest_sc_subsequent_filters_test4 CPPUNITTRACE="gdb --args"
    # for interactive debugging on Linux
make CppunitTest_sc_subsequent_filters_test4 VALGRIND=memcheck
    # for memory checking
make CppunitTest_sc_subsequent_filters_test4 DEBUGCPPUNIT=TRUE
    # for exception catching

You can limit the execution to just one particular test by:

make CPPUNIT_TEST_NAME="testXYZ" ...above mentioned params...

make[1]: *** [/tmp/zram1/core/solenv/gbuild/CppunitTest.mk:128: /tmp/zram1/core/workdir/CppunitTest/sc_subsequent_filters_test4.test] Error 1
make: *** [Makefile:310: build] Error 2

```
Errors above in the above log are in `slowcheck` (`sc_*`), more precisely:
```
[_RUN_____] testXLSDefColWidth::TestBody
/tmp/zram1/core/sc/qa/unit/subsequent_filters_test3.cxx:684:testXLSDefColWidth::TestBody
equality assertion failed
- Expected: 841
- Actual  : 1005

[_RUN_____] testChartImportXLS::TestBody
/tmp/zram1/core/sc/qa/unit/subsequent_filters_test4.cxx:311:testChartImportXLS::TestBody
equality assertion failed
- Expected: 9319
- Actual  : 11137
```
Strangely it does not fail on `CppunitTest_sd_export_tests-ooxml2` like in the `nix build` I did [previously](https://github.com/NixOS/nixpkgs/pull/485564#issuecomment-3975448924):
```console
$ make CppunitTest_sd_export_tests-ooxml2 DBUS_SESSION_BUS_ADDRESS=unix:path=/run/user/$UID/bus XDG_RUNTIME_DIR=/run/user/$UID
Automatic fetching of external tarballs is disabled.
make -j 8 -rs -f /tmp/zram1/core/Makefile.gbuild CppunitTest_sd_export_tests-ooxml2
[build CUT] sd_export_tests-ooxml2
```
Neither does this:
```console
$ make CppunitTest_sd_export_tests-ooxml2 CPPUNITTRACE="gdb --args" DBUS_SESSION_BUS_ADDRESS=unix:path=/run/user/$UID/bus XDG_RUNTIME_DIR=/run/user/$UID
```
But this does fail:
```console
$ make CppunitTest_sd_export_tests-ooxml2 DEBUGCPPUNIT=TRUE DBUS_SESSION_BUS_ADDRESS=unix:path=/run/user/$UID/bus XDG_RUNTIME_DIR=/run/user/$UID
```
by spitting out an awful lot of duplicated gdb stack straces, some seem to be trying to export or write a file:
```
Thread 1 "cppunittester" hit Catchpoint 1 (exception thrown), 0x00007ffff7d415f0 in __cxa_throw () from /nix/store/ihpdbhy4rfxaixiamyb588zfc3vj19al-gcc-15.2.0-lib/lib/libstdc++.so.6
#0  0x00007ffff7d415f0 in __cxa_throw () from /nix/store/ihpdbhy4rfxaixiamyb588zfc3vj19al-gcc-15.2.0-lib/lib/libstdc++.so.6
ngi-nix/ngipkgs#1  0x00007fffee25c845 in SdUnoPageBackground::getPropertyValue(rtl::OUString const&) [clone .cold] () from /tmp/zram1/core/instdir/program/libsdlo.so
ngi-nix/ngipkgs#2  0x00007fffeecea358 in oox::drawingml::DrawingML::GetProperty(com::sun::star::uno::Reference<com::sun::star::beans::XPropertySet> const&, rtl::OUString const&) () from /tmp/zram1/core/instdir/program/libooxlo.so
ngi-nix/ngipkgs#3  0x00007fffeeceb4de in oox::drawingml::DrawingML::WriteGraphicCropProperties(com::sun::star::uno::Reference<com::sun::star::beans::XPropertySet> const&, Size const&, MapMode const&) () from /tmp/zram1/core/instdir/program/libooxlo.so
ngi-nix/projects#4  0x00007fffeeced67f in oox::drawingml::DrawingML::WriteSrcRectXGraphic(com::sun::star::uno::Reference<com::sun::star::beans::XPropertySet> const&, com::sun::star::uno::Reference<com::sun::star::graphic::XGraphic> const&) () from /tmp/zram1/core/instdir/program/libooxlo.so
ngi-nix/ngipkgs#5  0x00007fffeed128b6 in oox::drawingml::DrawingML::WriteXGraphicBlipFill(com::sun::star::uno::Reference<com::sun::star::beans::XPropertySet> const&, com::sun::star::uno::Reference<com::sun::star::graphic::XGraphic> const&, int, bool, bool, com::sun::star::awt::Size const&) () from /tmp/zram1/core/instdir/program/libooxlo.so
ngi-nix/ngipkgs#6  0x00007fffeed12af8 in oox::drawingml::DrawingML::WriteBlipFill(com::sun::star::uno::Reference<com::sun::star::beans::XPropertySet> const&, com::sun::star::awt::Size const&, rtl::OUString const&, int) () from /tmp/zram1/core/instdir/program/libooxlo.so
ngi-nix/projects#5  0x00007fffeed13170 in oox::drawingml::DrawingML::WriteFill(com::sun::star::uno::Reference<com::sun::star::beans::XPropertySet> const&, com::sun::star::awt::Size const&) () from /tmp/zram1/core/instdir/program/libooxlo.so
ngi-nix/ngipkgs#8  0x00007fffee3700f1 in oox::core::PowerPointExport::ImplWriteBackground(std::shared_ptr<sax_fastparser::FastSerializerHelper> const&, com::sun::star::uno::Reference<com::sun::star::beans::XPropertySet> const&) () from /tmp/zram1/core/instdir/program/libsdlo.so
ngi-nix/ngipkgs#9  0x00007fffee37e2ab in oox::core::PowerPointExport::ImplWriteSlide(unsigned int, unsigned int, unsigned short, bool, com::sun::star::uno::Reference<com::sun::star::beans::XPropertySet> const&) () from /tmp/zram1/core/instdir/program/libsdlo.so
ngi-nix/ngipkgs#10 0x00007fffee36995e in PPTWriterBase::CreateSlide(unsigned int) () from /tmp/zram1/core/instdir/program/libsdlo.so
ngi-nix/ngipkgs#11 0x00007fffee36b0eb in PPTWriterBase::exportPPT(std::vector<com::sun::star::beans::PropertyValue, std::allocator<com::sun::star::beans::PropertyValue> > const&) () from /tmp/zram1/core/instdir/program/libsdlo.so
ngi-nix/ngipkgs#12 0x00007fffee37d05e in oox::core::PowerPointExport::exportDocument() () from /tmp/zram1/core/instdir/program/libsdlo.so
ngi-nix/projects#6 0x00007fffeeb9ded9 in oox::core::FilterBase::filter(com::sun::star::uno::Sequence<com::sun::star::beans::PropertyValue> const&) () from /tmp/zram1/core/instdir/program/libooxlo.so
ngi-nix/ngipkgs#14 0x00007fffeedc5d88 in oox::ppt::PowerPointImport::filter(com::sun::star::uno::Sequence<com::sun::star::beans::PropertyValue> const&) () from /tmp/zram1/core/instdir/program/libooxlo.so
ngi-nix/ngipkgs#15 0x00007fffedc3483a in SfxObjectShell::ExportTo(SfxMedium&) () from /tmp/zram1/core/instdir/program/libsfxlo.so
ngi-nix/projects#7 0x00007fffedc3b55b in SfxObjectShell::SaveTo_Impl(SfxMedium&, SfxItemSet const*) () from /tmp/zram1/core/instdir/program/libsfxlo.so
ngi-nix/ngipkgs#17 0x00007fffedc3f755 in SfxObjectShell::PreDoSaveAs_Impl(rtl::OUString const&, rtl::OUString const&, SfxItemSet const&, com::sun::star::uno::Sequence<com::sun::star::beans::PropertyValue> const&) () from /tmp/zram1/core/instdir/program/libsfxlo.so
ngi-nix/ngipkgs#18 0x00007fffedc4065a in SfxObjectShell::CommonSaveAs_Impl(INetURLObject const&, rtl::OUString const&, SfxItemSet&, com::sun::star::uno::Sequence<com::sun::star::beans::PropertyValue> const&) () from /tmp/zram1/core/instdir/program/libsfxlo.so
ngi-nix/ngipkgs#19 0x00007fffedc1811b in SfxObjectShell::APISaveAs_Impl(std::basic_string_view<char16_t, std::char_traits<char16_t> >, SfxItemSet&, com::sun::star::uno::Sequence<com::sun::star::beans::PropertyValue> const&) () from /tmp/zram1/core/instdir/program/libsfxlo.so
ngi-nix/ngipkgs#20 0x00007fffedc72e11 in SfxBaseModel::impl_store(rtl::OUString const&, com::sun::star::uno::Sequence<com::sun::star::beans::PropertyValue> const&, bool) () from /tmp/zram1/core/instdir/program/libsfxlo.so
ngi-nix/ngipkgs#21 0x00007fffedc750dd in SfxBaseModel::storeToURL(rtl::OUString const&, com::sun::star::uno::Sequence<com::sun::star::beans::PropertyValue> const&) () from /tmp/zram1/core/instdir/program/libsfxlo.so
ngi-nix/ngipkgs#22 0x00007fffed469a61 in UnoApiTest::saveWithParams(com::sun::star::uno::Sequence<com::sun::star::beans::PropertyValue> const&) () from /tmp/zram1/core/workdir/LinkTarget/CppunitTest/../Library/libsubsequenttest.so
ngi-nix/ngipkgs#23 0x00007fffed469e0a in UnoApiTest::save(rtl::OUString const&, char const*) () from /tmp/zram1/core/workdir/LinkTarget/CppunitTest/../Library/libsubsequenttest.so
ngi-nix/ngipkgs#24 0x00007fffef76513a in testRepeatBitmapMode::TestBody() () from /tmp/zram1/core/workdir/LinkTarget/CppunitTest/libtest_sd_export_tests-ooxml2.so
ngi-nix/ngipkgs#25 0x00007ffff7f9bdb1 in CppUnit::TestCaseMethodFunctor::operator()() const () from /nix/store/zpq7hlk7437x6s68xkdhl6m3pk95gdn3-cppunit-1.15.1/lib/libcppunit-1.15.so.1
ngi-nix/ngipkgs#26 0x00007ffff76231b0 in (anonymous namespace)::Prot::protect(CppUnit::Functor const&, CppUnit::ProtectorContext const&) () from /tmp/zram1/core/workdir/LinkTarget/Library/unoexceptionprotector.so
ngi-nix/ngipkgs#27 0x00007ffff7f91cc0 in CppUnit::DefaultProtector::protect(CppUnit::Functor const&, CppUnit::ProtectorContext const&) () from /nix/store/zpq7hlk7437x6s68xkdhl6m3pk95gdn3-cppunit-1.15.1/lib/libcppunit-1.15.so.1
ngi-nix/ngipkgs#28 0x00007ffff7f98ee7 in CppUnit::ProtectorChain::protect(CppUnit::Functor const&, CppUnit::ProtectorContext const&) () from /nix/store/zpq7hlk7437x6s68xkdhl6m3pk95gdn3-cppunit-1.15.1/lib/libcppunit-1.15.so.1
ngi-nix/ngipkgs#29 0x00007ffff7fa2f0f in CppUnit::TestResult::protect(CppUnit::Functor const&, CppUnit::Test*, std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> > const&) () from /nix/store/zpq7hlk7437x6s68xkdhl6m3pk95gdn3-cppunit-1.15.1/lib/libcppunit-1.15.so.1
ngi-nix/ngipkgs#30 0x00007ffff7f9bb13 in CppUnit::TestCase::run(CppUnit::TestResult*) () from /nix/store/zpq7hlk7437x6s68xkdhl6m3pk95gdn3-cppunit-1.15.1/lib/libcppunit-1.15.so.1
ngi-nix/ngipkgs#31 0x00007ffff7f9c133 in CppUnit::TestComposite::doRunChildTests(CppUnit::TestResult*) () from /nix/store/zpq7hlk7437x6s68xkdhl6m3pk95gdn3-cppunit-1.15.1/lib/libcppunit-1.15.so.1
ngi-nix/ngipkgs#32 0x00007ffff7f9c1b8 in CppUnit::TestComposite::run(CppUnit::TestResult*) () from /nix/store/zpq7hlk7437x6s68xkdhl6m3pk95gdn3-cppunit-1.15.1/lib/libcppunit-1.15.so.1
ngi-nix/ngipkgs#33 0x00007ffff7f9c133 in CppUnit::TestComposite::doRunChildTests(CppUnit::TestResult*) () from /nix/store/zpq7hlk7437x6s68xkdhl6m3pk95gdn3-cppunit-1.15.1/lib/libcppunit-1.15.so.1
ngi-nix/ngipkgs#34 0x00007ffff7f9c1b8 in CppUnit::TestComposite::run(CppUnit::TestResult*) () from /nix/store/zpq7hlk7437x6s68xkdhl6m3pk95gdn3-cppunit-1.15.1/lib/libcppunit-1.15.so.1
ngi-nix/ngipkgs#35 0x00007ffff7fa2703 in CppUnit::TestResult::runTest(CppUnit::Test*) () from /nix/store/zpq7hlk7437x6s68xkdhl6m3pk95gdn3-cppunit-1.15.1/lib/libcppunit-1.15.so.1
ngi-nix/ngipkgs#36 0x00007ffff7fa541f in CppUnit::TestRunner::run(CppUnit::TestResult&, std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> > const&) () from /nix/store/zpq7hlk7437x6s68xkdhl6m3pk95gdn3-cppunit-1.15.1/lib/libcppunit-1.15.so.1
ngi-nix/ngipkgs#37 0x000055555555b1a0 in (anonymous namespace)::ProtectedFixtureFunctor::run() const ()
ngi-nix/ngipkgs#38 0x000055555555bf78 in main2() ()
ngi-nix/ngipkgs#39 0x0000555555559153 in main ()
```
```
Thread 1 "cppunittester" hit Catchpoint 1 (exception thrown), 0x00007ffff7d415f0 in __cxa_throw () from /nix/store/ihpdbhy4rfxaixiamyb588zfc3vj19al-gcc-15.2.0-lib/lib/libstdc++.so.6
#0  0x00007ffff7d415f0 in __cxa_throw () from /nix/store/ihpdbhy4rfxaixiamyb588zfc3vj19al-gcc-15.2.0-lib/lib/libstdc++.so.6
ngi-nix/ngipkgs#1  0x00007fffeaef6e0b in OStorage::isStorageElement(rtl::OUString const&) [clone .cold] () from /tmp/zram1/core/instdir/program/libxstor.so
ngi-nix/ngipkgs#2  0x00007fffeed6e163 in oox::ZipStorage::implOpenSubStorage(rtl::OUString const&, bool) () from /tmp/zram1/core/instdir/program/libooxlo.so
ngi-nix/ngipkgs#3  0x00007fffeed6b245 in oox::StorageBase::getSubStorage(rtl::OUString const&, bool) () from /tmp/zram1/core/instdir/program/libooxlo.so
ngi-nix/projects#4  0x00007fffeed6bb71 in oox::StorageBase::openOutputStream(rtl::OUString const&) () from /tmp/zram1/core/instdir/program/libooxlo.so
ngi-nix/ngipkgs#5  0x00007fffeed6bb87 in oox::StorageBase::openOutputStream(rtl::OUString const&) () from /tmp/zram1/core/instdir/program/libooxlo.so
ngi-nix/ngipkgs#6  0x00007fffeeb9a719 in oox::core::FilterBase::openOutputStream(rtl::OUString const&) const () from /tmp/zram1/core/instdir/program/libooxlo.so
ngi-nix/projects#5  0x00007fffeebac887 in oox::core::XmlFilterBase::openFragmentStream(rtl::OUString const&, rtl::OUString const&) () from /tmp/zram1/core/instdir/program/libooxlo.so
ngi-nix/ngipkgs#8  0x00007fffeebaca55 in oox::core::XmlFilterBase::openFragmentStreamWithSerializer(rtl::OUString const&, rtl::OUString const&) () from /tmp/zram1/core/instdir/program/libooxlo.so
ngi-nix/ngipkgs#9  0x00007fffee37e087 in oox::core::PowerPointExport::ImplWriteSlide(unsigned int, unsigned int, unsigned short, bool, com::sun::star::uno::Reference<com::sun::star::beans::XPropertySet> const&) () from /tmp/zram1/core/instdir/program/libsdlo.so
ngi-nix/ngipkgs#10 0x00007fffee36995e in PPTWriterBase::CreateSlide(unsigned int) () from /tmp/zram1/core/instdir/program/libsdlo.so
ngi-nix/ngipkgs#11 0x00007fffee36b0eb in PPTWriterBase::exportPPT(std::vector<com::sun::star::beans::PropertyValue, std::allocator<com::sun::star::beans::PropertyValue> > const&) () from /tmp/zram1/core/instdir/program/libsdlo.so
ngi-nix/ngipkgs#12 0x00007fffee37d05e in oox::core::PowerPointExport::exportDocument() () from /tmp/zram1/core/instdir/program/libsdlo.so
ngi-nix/projects#6 0x00007fffeeb9ded9 in oox::core::FilterBase::filter(com::sun::star::uno::Sequence<com::sun::star::beans::PropertyValue> const&) () from /tmp/zram1/core/instdir/program/libooxlo.so
ngi-nix/ngipkgs#14 0x00007fffeedc5d88 in oox::ppt::PowerPointImport::filter(com::sun::star::uno::Sequence<com::sun::star::beans::PropertyValue> const&) () from /tmp/zram1/core/instdir/program/libooxlo.so
ngi-nix/ngipkgs#15 0x00007fffedc3483a in SfxObjectShell::ExportTo(SfxMedium&) () from /tmp/zram1/core/instdir/program/libsfxlo.so
ngi-nix/projects#7 0x00007fffedc3b55b in SfxObjectShell::SaveTo_Impl(SfxMedium&, SfxItemSet const*) () from /tmp/zram1/core/instdir/program/libsfxlo.so
ngi-nix/ngipkgs#17 0x00007fffedc3f755 in SfxObjectShell::PreDoSaveAs_Impl(rtl::OUString const&, rtl::OUString const&, SfxItemSet const&, com::sun::star::uno::Sequence<com::sun::star::beans::PropertyValue> const&) () from /tmp/zram1/core/instdir/program/libsfxlo.so
ngi-nix/ngipkgs#18 0x00007fffedc4065a in SfxObjectShell::CommonSaveAs_Impl(INetURLObject const&, rtl::OUString const&, SfxItemSet&, com::sun::star::uno::Sequence<com::sun::star::beans::PropertyValue> const&) () from /tmp/zram1/core/instdir/program/libsfxlo.so
ngi-nix/ngipkgs#19 0x00007fffedc1811b in SfxObjectShell::APISaveAs_Impl(std::basic_string_view<char16_t, std::char_traits<char16_t> >, SfxItemSet&, com::sun::star::uno::Sequence<com::sun::star::beans::PropertyValue> const&) () from /tmp/zram1/core/instdir/program/libsfxlo.so
ngi-nix/ngipkgs#20 0x00007fffedc72e11 in SfxBaseModel::impl_store(rtl::OUString const&, com::sun::star::uno::Sequence<com::sun::star::beans::PropertyValue> const&, bool) () from /tmp/zram1/core/instdir/program/libsfxlo.so
ngi-nix/ngipkgs#21 0x00007fffedc750dd in SfxBaseModel::storeToURL(rtl::OUString const&, com::sun::star::uno::Sequence<com::sun::star::beans::PropertyValue> const&) () from /tmp/zram1/core/instdir/program/libsfxlo.so
ngi-nix/ngipkgs#22 0x00007fffed469a61 in UnoApiTest::saveWithParams(com::sun::star::uno::Sequence<com::sun::star::beans::PropertyValue> const&) () from /tmp/zram1/core/workdir/LinkTarget/CppunitTest/../Library/libsubsequenttest.so
ngi-nix/ngipkgs#23 0x00007fffed469e0a in UnoApiTest::save(rtl::OUString const&, char const*) () from /tmp/zram1/core/workdir/LinkTarget/CppunitTest/../Library/libsubsequenttest.so
ngi-nix/ngipkgs#24 0x00007fffef76513a in testRepeatBitmapMode::TestBody() () from /tmp/zram1/core/workdir/LinkTarget/CppunitTest/libtest_sd_export_tests-ooxml2.so
ngi-nix/ngipkgs#25 0x00007ffff7f9bdb1 in CppUnit::TestCaseMethodFunctor::operator()() const () from /nix/store/zpq7hlk7437x6s68xkdhl6m3pk95gdn3-cppunit-1.15.1/lib/libcppunit-1.15.so.1
ngi-nix/ngipkgs#26 0x00007ffff76231b0 in (anonymous namespace)::Prot::protect(CppUnit::Functor const&, CppUnit::ProtectorContext const&) () from /tmp/zram1/core/workdir/LinkTarget/Library/unoexceptionprotector.so
ngi-nix/ngipkgs#27 0x00007ffff7f91cc0 in CppUnit::DefaultProtector::protect(CppUnit::Functor const&, CppUnit::ProtectorContext const&) () from /nix/store/zpq7hlk7437x6s68xkdhl6m3pk95gdn3-cppunit-1.15.1/lib/libcppunit-1.15.so.1
ngi-nix/ngipkgs#28 0x00007ffff7f98ee7 in CppUnit::ProtectorChain::protect(CppUnit::Functor const&, CppUnit::ProtectorContext const&) () from /nix/store/zpq7hlk7437x6s68xkdhl6m3pk95gdn3-cppunit-1.15.1/lib/libcppunit-1.15.so.1
ngi-nix/ngipkgs#29 0x00007ffff7fa2f0f in CppUnit::TestResult::protect(CppUnit::Functor const&, CppUnit::Test*, std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> > const&) () from /nix/store/zpq7hlk7437x6s68xkdhl6m3pk95gdn3-cppunit-1.15.1/lib/libcppunit-1.15.so.1
ngi-nix/ngipkgs#30 0x00007ffff7f9bb13 in CppUnit::TestCase::run(CppUnit::TestResult*) () from /nix/store/zpq7hlk7437x6s68xkdhl6m3pk95gdn3-cppunit-1.15.1/lib/libcppunit-1.15.so.1
ngi-nix/ngipkgs#31 0x00007ffff7f9c133 in CppUnit::TestComposite::doRunChildTests(CppUnit::TestResult*) () from /nix/store/zpq7hlk7437x6s68xkdhl6m3pk95gdn3-cppunit-1.15.1/lib/libcppunit-1.15.so.1
ngi-nix/ngipkgs#32 0x00007ffff7f9c1b8 in CppUnit::TestComposite::run(CppUnit::TestResult*) () from /nix/store/zpq7hlk7437x6s68xkdhl6m3pk95gdn3-cppunit-1.15.1/lib/libcppunit-1.15.so.1
ngi-nix/ngipkgs#33 0x00007ffff7f9c133 in CppUnit::TestComposite::doRunChildTests(CppUnit::TestResult*) () from /nix/store/zpq7hlk7437x6s68xkdhl6m3pk95gdn3-cppunit-1.15.1/lib/libcppunit-1.15.so.1
ngi-nix/ngipkgs#34 0x00007ffff7f9c1b8 in CppUnit::TestComposite::run(CppUnit::TestResult*) () from /nix/store/zpq7hlk7437x6s68xkdhl6m3pk95gdn3-cppunit-1.15.1/lib/libcppunit-1.15.so.1
ngi-nix/ngipkgs#35 0x00007ffff7fa2703 in CppUnit::TestResult::runTest(CppUnit::Test*) () from /nix/store/zpq7hlk7437x6s68xkdhl6m3pk95gdn3-cppunit-1.15.1/lib/libcppunit-1.15.so.1
ngi-nix/ngipkgs#36 0x00007ffff7fa541f in CppUnit::TestRunner::run(CppUnit::TestResult&, std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> > const&) () from /nix/store/zpq7hlk7437x6s68xkdhl6m3pk95gdn3-cppunit-1.15.1/lib/libcppunit-1.15.so.1
ngi-nix/ngipkgs#37 0x000055555555b1a0 in (anonymous namespace)::ProtectedFixtureFunctor::run() const ()
ngi-nix/ngipkgs#38 0x000055555555bf78 in main2() ()
ngi-nix/ngipkgs#39 0x0000555555559153 in main ()
```
But I'm not sure any of this is relevant.
